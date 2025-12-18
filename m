From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 15:06:59 +0000
Message-ID: <471934.c3670764870@nixpkgs.nixlore.dev>
In-Reply-To: <471934@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#issuecomment-3670764870
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To manually test this PR:

1. edit `nixos/tests/peerbanhelper.nix`

```nix
{ lib, pkgs, ... }:

{
  name = "peerbanhelper";

  nodes.machine =
    { ... }:
    {
      environment.systemPackages = with pkgs; [
        curl
      ];
      services.peerbanhelper = {
        enable = true;
        port = 9898;
        openFirewall = true;
      };
      services.qbittorrent = {
        enable = true;
        webuiPort = 8080;
        openFirewall = true;
      };
      virtualisation.forwardPorts = [
        { from = "host"; host.port = 8080; guest.port = 8080; }
        { from = "host"; host.port = 9898; guest.port = 9898; }
      ];
    };

  testScript = ''
    machine.wait_for_unit("peerbanhelper.service")
    machine.wait_for_open_port(9898)
    response = machine.succeed("curl -f http://localhost:9898")
    if "PeerBanHelper" not in response:
      raise Exception("WebUI did not return expected content")
  '';

  meta = {
    maintainers = with lib.maintainers; [ Misaka13514 ];
  };
}
```

2. execute `nix build -L .#nixosTests.peerbanhelper.driver`
3. execute `./result/bin/nixos-test-driver --interactive`
4. type `start_all()`
5. check vm logs:

```dmesg
machine # [   18.388557] qbittorrent-nox[892]: ******** Information ********
machine # [   18.397431] qbittorrent-nox[892]: To control qBittorrent, access the WebUI at: http://localhost:8080
machine # [   18.411326] qbittorrent-nox[892]: The WebUI administrator username is: admin
machine # [   18.420784] qbittorrent-nox[892]: The WebUI administrator password was not set. A temporary password is provided for this session: qxNDUCHQB
machine # [   18.438834] qbittorrent-nox[892]: You should set your own password in program preferences.
```

6. open http://localhost:9898 in your browser
7. setup following the instructions, use qbittorrent as downloader
   - endpoint: `http://localhost:8080`
   - username: `admin`
   - password: `qxNDUCHQB` (in logs)
8. type `machine.shell_interact()` if you want to test in the vm further more

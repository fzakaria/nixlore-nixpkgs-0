From: "tzok" <tzok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: ssh-agent integration stopped working
Date: Tue, 02 Dec 2025 13:25:26 +0000
Message-ID: <467096.c3602049536@nixpkgs.nixlore.dev>
In-Reply-To: <467096@nixpkgs.nixlore.dev>
References: <467096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467096#issuecomment-3602049536
X-GitHub-Login: tzok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup. In the previous generation, I confirm that i3 process sees `SSH_AUTH_SOCK` and therefore it passes it further to KeepassXC. In the newest generation, i3 no longer sees this environment variable.

My current workaround:
1. Set the environment in systemd user session:
   ```nix
   systemd.user.services."ssh-agent".Service.ExecStartPost =
        "${pkgs.systemd}/bin/systemctl --user set-environment SSH_AUTH_SOCK=%t/ssh-agent";
   ```
2. Start KeepassXC via systemd, not i3 startup mechanism:
   ```nix
   systemd.user.services."keepassxc" = {
     Unit = {
       Description = "KeepassXC Password Manager";
       After = [
         "graphical-session-pre.target"
         "ssh-agent.service"
       ];
       PartOf = [ "graphical-session.target" ];
     };
     Service = {
       ExecStart = "${pkgs.keepassxc}/bin/keepassxc";
       Restart = "on-failure";
     };
     Install = {
       WantedBy = [ "graphical-session.target" ];
     };
   };
   ```

I am not sure what changed, why or was it planned/expected.

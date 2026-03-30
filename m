From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix builds cannot be done as an unpriviliged user within NixOS tests
Date: Mon, 30 Mar 2026 23:47:22 +0000
Message-ID: <505137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505137
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro (on f949947f9c4a9c6e1fea9067265f192d66236774):
```nix
(import ./. { }).testers.runNixOSTest (
  { pkgs, ... }:
  {
    name = "foo";
    nodes.machine.users.users.alice.isNormalUser = true;

    testScript =
      let
        src = pkgs.writeTextDir "meow.nix" /* nix */ ''
          derivation {
            name = "foo";
            system = builtins.currentSystem;
            builder = "/bin/sh";
            args = ["-c" "printf foo > $out"];
          }
        '';
      in
      /* python */ ''
        machine.wait_for_unit("multi-user.target")
        machine.copy_from_host("${src}", "/home/alice/foo")
        print(machine.succeed("chown -R alice /home/alice/foo && ls -lah /home/alice"))
        machine.succeed("runuser - alice -c 'cd foo && nix-build meow.nix'")
      '';
  }
)
```
```
machine: (finished: waiting for unit multi-user.target, in 12.68 seconds)
machine: must succeed: mkdir -p /tmp/shared/tmpeehp4t_a
machine: (finished: must succeed: mkdir -p /tmp/shared/tmpeehp4t_a, in 0.02 seconds)
machine: must succeed: mkdir -p /home/alice
machine: (finished: must succeed: mkdir -p /home/alice, in 0.02 seconds)
machine: must succeed: cp -r /tmp/shared/tmpeehp4t_a/1km21isbzkcdhq7zkybwbv62s6xi9wsg-meow.nix /home/alice/foo
machine: (finished: must succeed: cp -r /tmp/shared/tmpeehp4t_a/1km21isbzkcdhq7zkybwbv62s6xi9wsg-meow.nix /home/alice/foo, in 0.02 seconds)
machine: must succeed: chown -R alice /home/alice/foo && ls -lah /home/alice
machine: (finished: must succeed: chown -R alice /home/alice/foo && ls -lah /home/alice, in 0.03 seconds)
total 12K
drwx------ 3 alice users 4.0K Mar 30 23:45 .
drwxr-xr-x 3 root  root  4.0K Mar 30 23:45 ..
dr-xr-xr-x 2 alice root  4.0K Mar 30 23:45 foo

machine: must succeed: runuser - alice -c 'cd foo && nix-build meow.nix'
machine # [   11.982657] runuser[920]: pam_unix(runuser-l:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   12.053825] systemd[1]: Started Nix Daemon.
machine # [   12.119743] nix-daemon[925]: accepted connection from pid 923, user alice
machine # warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Could not resolve hostname (6) Could not resolve host: cache.nixos.org; retrying in 326 ms
machine # warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Could not resolve hostname (6) Could not resolve host: cache.nixos.org; retrying in 629 ms
machine # warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Could not resolve hostname (6) Could not resolve host: cache.nixos.org; retrying in 1339 ms
machine # warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Could not resolve hostname (6) Could not resolve host: cache.nixos.org; retrying in 2524 ms
machine # warning: unable to download 'https://cache.nixos.org/nix-cache-info': Could not resolve hostname (6) Could not resolve host: cache.nixos.org
machine # this derivation will be built:
machine #   /nix/store/3406ac536cyqzgk56p3jaaqwi7xwwlab-foo.drv
machine # building '/nix/store/3406ac536cyqzgk56p3jaaqwi7xwwlab-foo.drv'...
machine # error: creating symlink '/home/alice/foo/result.tmp-923-1804289383' -> '/nix/store/iah1xl361jpr0k1sw95hsrbsly0bjgrb-foo': Permission denied
machine # [   17.087450] runuser[920]: pam_unix(runuser-l:session): session closed for user alice
```

I think the kicker here is that it's a separate directory within the home directory (I can't repro if it's just a file), but even if I `chown -R alice:users` to match the rest of the home directory, no luck.

cc @tfc @roberth as the two people likely to know what's going on here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505137

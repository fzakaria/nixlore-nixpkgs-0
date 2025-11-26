From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Can=E2=80=99t_rebuild_Nixos_due_to_Emacs_org_ELPA_package_unava?= =?utf-8?q?ilable_upstream?=
Date: Wed, 26 Nov 2025 14:57:05 +0000
Message-ID: <465282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465282
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As detailed in [this conversation](https://discourse.nixos.org/t/cant-rebuild-nixos-due-to-emacs-org-elpa-package-unavailable-upstream/72431). Here are the steps to reproduce:

- `nix flake update`

- `nixos-rebuild switch --flake -v`

- The following error shows-up:

```nix
error: builder for '/nix/store/mn0a6djjnz10459crd4b8kxmwjq2haap-org-9.7.27.tar.drv' failed with exit code 1;
       last 25 log lines:
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://elpa.gnu.org/packages/org-9.7.27.tar.lz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download org-9.7.27.tar from any mirror
       For full logs, run:
         nix log /nix/store/mn0a6djjnz10459crd4b8kxmwjq2haap-org-9.7.27.tar.drv
error: 1 dependencies of derivation '/nix/store/hb1a0sfgzxw5v4q41rqah9n5d27g25ss-emacs-org-9.7.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1nl5y7amgwagml619rjq8vx8rq2dcrh1-emacs-org-journal-20250306.1429.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bnrxs5ihmrryrl98600babkikfjp8v0n-emacs-org-noter-20240918.1703.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9ccrh6jmh4iwpccw6q7xk4wwjhnsjz13-emacs-org-roam-20250324.2140.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k9xpb31y9mqfkncyy9jpqy3b9q6wpcg7-emacs-gtk3-with-packages-30.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xsdmhb733kgnimwdzdybv9z1ydacrjwy-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ly3kjy7snxj8jsv958vlhb4zhif81z0-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7ri32jwp5rhx2p2c0szh0if5b9230mn1-user-environment.drv' failed to build
copying path '/nix/store/nwwzxl33x930c6zkxbnrkjmwqmlfwzn7-tinysparql-3.9.2' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/a6f9vgy0si7gxvb8rnv3zg5bajwqq189-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kxmc70ks66qlsdg9am8bpc6i1q9zb4wk-nixos-system-fixable-25.05.20251124.1c8ba8d.drv' failed to build
```

`epkgs.org-roam` seems to be calling and outdated version of org that should be updated. Not sure how to do it myself, help would be much appreciated, thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465282

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 18:32:04 +0000
Message-ID: <580634.rc4446223216@nixpkgs.nixlore.dev>
In-Reply-To: <580634.rc4445042896@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.rc4445042896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4446223216
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -1,289 +1,82 @@
> [...]
> -            ]
> -            if not all(
> -                re.search(filter, clipboard) for filter in filters
> -            ):
> -                assert False, "Version info not correct."
> +      # chromium refuses to run as root user
> +      test-support.displayManager.auto.user = "alice";
> +      environment.variables."XAUTHORITY" = "${config.users.users.alice.home}/.Xauthority";

Both nspawn and qemu need this to work.
I did try to use the following alternative, which appears more common in `nixos/tests/`, but that only works with qemu not nspawn:

```diff
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index b1df6c36f008..be21e0de45a6 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -36,7 +36,6 @@
 
       # chromium refuses to run as root user
       test-support.displayManager.auto.user = "alice";
-      environment.variables."XAUTHORITY" = "${config.users.users.alice.home}/.Xauthority";
 
       environment.systemPackages = [
         chromiumPackage
@@ -46,6 +45,8 @@
 
   testScript = ''
     machine.wait_for_x()
+    machine.wait_for_file("/home/alice/.Xauthority")
+    machine.succeed("xauth merge ~alice/.Xauthority")
 
     with subtest("file:///"):
         machine.execute("runuser alice chromium file:/// >&2 &")

```

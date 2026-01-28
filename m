From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 11:59:35 +0000
Message-ID: <478109.rc2736311400@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720660277@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720660277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736311400
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -112,10 +121,75 @@ def __init__(
> [...]
> +                Path("/sys/fs/cgroup").mkdir(parents=True, exist_ok=True)
> +                subprocess.run(
> +                    ["mount", "-t", "cgroup2", "none", "/sys/fs/cgroup"], check=True
> +                )
> +
> +        # ensure /etc/os-release exists
> +        if not os.path.isfile("/etc/os-release"):
> +            subprocess.run(["touch", "/etc/os-release"], check=True)

Update: I just tried setting that option, but then this mechanism kicks in:
https://github.com/systemd/systemd/blob/2e14be9a84e1edb295d285db75e555695575108c/src/nspawn/nspawn-mount.c#L608-L611
and tries to bind-mount first `/etc/os-release` and then `/usr/lib/os-release` from the host (which both don't exist in the sandbox).

The conclusion seems to me that creating an empty `/etc/os-release` is the best way around this.

If you want to try this yourself:

```diff
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 8fce372eec9c..c296bb107886 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -173,9 +173,8 @@ class Driver:
                     ["mount", "-t", "cgroup2", "none", "/sys/fs/cgroup"], check=True
                 )
 
-        # ensure /etc/os-release exists
-        if not os.path.isfile("/etc/os-release"):
-            subprocess.run(["touch", "/etc/os-release"], check=True)
+        # NspawnMachine starts with SYSTEMD_NSPAWN_CHECK_OS_RELEASE=0
+        # so ensuring /etc/os-release exists is not necessary.
 
         # ensure /etc/machine-id exists and is non-empty
         if (
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index a4733aaa80af..5c52f868dad0 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1522,6 +1522,7 @@ class NspawnMachine(BaseMachine):
             env={
                 "RUN_NSPAWN_ROOT_DIR": str(self.state_dir),
                 "RUN_NSPAWN_SHARED_DIR": str(self.shared_dir),
+                "SYSTEMD_NSPAWN_CHECK_OS_RELEASE": "0",
             },
             stdin=subprocess.PIPE,
             stdout=subprocess.PIPE,
```

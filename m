From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardened: remove
Date: Fri, 01 May 2026 15:07:52 +0000
Message-ID: <502342.c4359951881@nixpkgs.nixlore.dev>
In-Reply-To: <502342@nixpkgs.nixlore.dev>
References: <502342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502342#issuecomment-4359951881
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script also currently wants to remove 6.12-hardened, because a new 6.12.x has just come out and it doesn't have a hardened release yet. It's not clear what to do about that when I update the kernels — surely it's not right for the attribute to be removed any time the hardened releases are even a few hours behind. The update script would need to be fixed for us to keep this.

6.12.85-hardened1 is released but the `update.py` is still removing 6.12.
https://github.com/anthraxx/linux-hardened/releases/tag/v6.12.85-hardened1

Sorry I am just a python noob here.
But it looks like the fallback is not picking up in the code.
How about something like this to keep both the 6.12.xx-hardened and 6.18.xx-hardened (keep two LTS versions)
nixos-25.11 is still using 6.12.69-hardened when enable hardened profile, and this patch can update `patches.json` to 6.12.85-hardened-1 along with 6.18.26-hardened-1

```diff
diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -212,6 +212,7 @@ with open(NIXPKGS_KERNEL_PATH / "kernels-org.json") as kernel_versions_json:
     }
 
     latest_lts = sorted(ver for ver, meta in kernels.items() if meta.get("lts", False))[-1]
+    latest_2_lts = sorted(ver for ver, meta in kernels.items() if meta.get("lts", False))[-2]
     keys = sorted(kernels.keys())
     latest_release = keys[-1]
     fallback = keys[-2]
@@ -220,7 +221,7 @@ g = Github(os.environ.get("GITHUB_TOKEN"))
 repo = g.get_repo(HARDENED_GITHUB_REPO)
 failures = False
 
-all_candidates = set([latest_lts, latest_release, fallback])
+all_candidates = set([latest_lts, latest_2_lts, latest_release, fallback])
 kernels_to_package = {}
 for release in repo.get_releases()[:30]:
     version = normalize_kernel_version(release.tag_name)
@@ -247,11 +248,11 @@ for release in repo.get_releases()[:30]:
     kernels_to_package[kernel_key] = ReleaseInfo(version=version, release=release)
 
 if latest_release in kernels_to_package:
-    if fallback != latest_lts:
+    if fallback != latest_lts and fallback != latest_2_lts:
         del kernels_to_package[fallback]
-    kernel_versions = set([latest_lts, latest_release])
+    kernel_versions = set([latest_lts, latest_2_lts, latest_release])
 else:
-    kernel_versions = set([latest_lts, fallback])
+    kernel_versions = set([latest_lts, latest_2_lts, fallback])
 
 # Remove patches for unpackaged kernel versions.
 removals = False
```

I just noticed hardened kernel dropped in unstable branch while investigating `copy.fail`, as I am using stable branch.

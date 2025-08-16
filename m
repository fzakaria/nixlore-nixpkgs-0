From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: fix the build with `sandbox = true`
Date: Sat, 16 Aug 2025 04:44:55 +0000
Message-ID: <431236.rc2280235395@nixpkgs.nixlore.dev>
In-Reply-To: <431236.patch.2ca19ba6eed7@nixpkgs.nixlore.dev>
References: <431236@nixpkgs.nixlore.dev> <431236.patch.2ca19ba6eed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431236#discussion_r2280235395
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch b/pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch
> @@ -0,0 +1,21 @@
> [...]
> +-	-c "Set CFBundleVersion '${BUILD_VERSION:-0n}'" \
> +-	-c "Set CFBundleShortVersionString '$VERSION'" \
> +-	"$dest" || exit 1
> ++PlistBuddy "$dest" <<EOF || exit 1
> ++    Set CommitHash '${COMMIT_HASH:--}'
> ++    Set BuildNumber '${BUILD_NUMBER:-0}'
> ++    Set CFBundleVersion '${BUILD_VERSION:-0n}'
> ++    Set CFBundleShortVersionString '$VERSION'

Built locally and can confirm that using double quotes works.

```suggestion
+    Set CommitHash "${COMMIT_HASH:--}"
+    Set BuildNumber "${BUILD_NUMBER:-0}"
+    Set CFBundleVersion "${BUILD_VERSION:-0n}"
+    Set CFBundleShortVersionString "$VERSION"
```

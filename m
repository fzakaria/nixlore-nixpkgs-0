From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: migrate into build-support
Date: Tue, 29 Jul 2025 19:47:35 +0000
Message-ID: <429410.rc2240791954@nixpkgs.nixlore.dev>
In-Reply-To: <429410.patch.6bc7e7de2042@nixpkgs.nixlore.dev>
References: <429410@nixpkgs.nixlore.dev> <429410.patch.6bc7e7de2042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429410#discussion_r2240791954
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -319,6 +319,9 @@ buildStdenv.mkDerivation {
>      ++ lib.optionals (lib.versionAtLeast version "139" && lib.versionOlder version "142") [
>        ./139-relax-apple-sdk.patch
>      ]
> +    ++ lib.optionals (lib.versionAtLeast version "142") [

Actually, instead of having multiple versions of this patch around and establishing the pattern that new patches need to be added every time Mozilla does a bump, would it be better to stick

```nix
# Mozilla bumps the minor version of the SDK requirement more frequently than necessary:
# https://bugzilla.mozilla.org/1959158
# https://bugzilla.mozilla.org/1974156
# But bumping the SDK in Nixpkgs is a pain.
# So we replace the required version number with *.0 so that we don't have to deal with it as much.
lib.optionalString (lib.versionAtLeast version "139") ''
  sed -i '/^ *def mac_sdk_min_version(/,+1s/\.[0-9]*/.0/' \
    build/moz.configure/toolchain.configure
''
```
into `postPatch` and remove this and the above?

(Non-blocking suggestion only.)

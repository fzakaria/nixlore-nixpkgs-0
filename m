From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: ignore structured attrs for source epoch
Date: Tue, 10 Nov 2026 15:57:36 +0000
Message-ID: <586202.patch.e8bd89fc4a1a@nixpkgs.nixlore.dev>
In-Reply-To: <586202@nixpkgs.nixlore.dev>
References: <586202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586202/commits/e8bd89fc4a1adc50b4353badc9be2ff50631a5ff
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The set-source-date-epoch-to-latest.sh stdenv hook is supposed to set
the SOURCE_DATE_EPOCH environment variable to the timestamp of the most
recent file in the package sources.  However, when building a package
with `__structuredAttrs = true` and `sourceRoot = "."`, it incorrectly
picks up the .attrs.sh, .attrs.json and env-vars files as if they should
be considered.  That means SOURCE_DATE_EPOCH is instead set to the time
of the build, and therefore is not useful for making builds
deterministic.

So that these files cannot be taken into account, exclude them from the
`find` command that looks for the newest updated files.
---
 .../setup-hooks/set-source-date-epoch-to-latest.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
index 51a130137c0c..f28d90651e41 100644
--- a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+++ b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
@@ -7,7 +7,7 @@ updateSourceDateEpoch() {
     # Get the last modification time of all regular files, sort them,
     # and get the most recent. Maybe we should use
     # https://github.com/0-wiz-0/findnewest here.
-    local -a res=($(find "$path" -type f -not -newer "$NIX_BUILD_TOP/.." -printf '%T@ "%p"\0' \
+    local -a res=($(find "$path" -type f -not -newer "$NIX_BUILD_TOP/.." -not -path ./.attrs.json -not -path ./.attrs.sh -not -path ./env-vars -printf '%T@ "%p"\0' \
                     | sort -n --zero-terminated | tail -n1 --zero-terminated | head -c -1))
     local time="${res[0]//\.[0-9]*/}" # remove the fraction part
     local newestFile="${res[1]}"

From: "Null Terminator" <nullterminator0@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: use `tr` for uppercase
Date: Sat, 28 Feb 2026 14:05:40 +0000
Message-ID: <495212.patch.23c46c60c0dc@nixpkgs.nixlore.dev>
In-Reply-To: <495212@nixpkgs.nixlore.dev>
References: <495212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495212/commits/23c46c60c0dca1e971425b43903dd87ea206e674
X-GitHub-Login: nullterminator-fyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since bash's parameter expansion for uppercase creates invalid
identifiers in certain locales (like Turkish), it is more ideal
to use `tr` for locale-agnostic string substitution.
---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 93aa7825f9a9..1d67e65baf20 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -60,7 +60,8 @@ do
     if
         PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
     then
-        export "${cmd^^}${role_post}=@targetPrefix@${cmd}";
+        upper_case="$(echo "$cmd" | tr "a-z" "A-Z")"
+        export "${upper_case}${role_post}=@targetPrefix@${cmd}";
     fi
 done
 

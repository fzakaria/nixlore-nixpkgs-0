From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd, pikchr: fix updateScript to strip time from date
Date: Fri, 13 Feb 2026 20:16:09 +0000
Message-ID: <490210.patch.abc2c516eed3@nixpkgs.nixlore.dev>
In-Reply-To: <490210@nixpkgs.nixlore.dev>
References: <490210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490210/commits/abc2c516eed3f4a5fced193eb2aa6dc5c56f6441
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/update.sh | 2 +-
 pkgs/by-name/pi/pikchr/update.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/update.sh b/pkgs/by-name/al/althttpd/update.sh
index 15e6d703cb52..bce9bd599fba 100755
--- a/pkgs/by-name/al/althttpd/update.sh
+++ b/pkgs/by-name/al/althttpd/update.sh
@@ -21,7 +21,7 @@ json_output=$(echo "$output" | gawk '/^{/{p=1} p')
 full_rev=$(echo "$json_output" | jq -r '.rev')
 new_rev="${full_rev:0:16}"  # Use 16-char prefix for consistency
 new_hash=$(echo "$json_output" | jq -r '.hash')
-commit_date=$(echo "$json_output" | jq -r '.date')
+commit_date=$(echo "$json_output" | jq -r '.date' | cut -dT -f1)
 
 # Fallback to current date if extraction fails
 if [ -z "$commit_date" ] || [ "$commit_date" = "null" ]; then
diff --git a/pkgs/by-name/pi/pikchr/update.sh b/pkgs/by-name/pi/pikchr/update.sh
index c565ab5cce6b..db88ede29fca 100755
--- a/pkgs/by-name/pi/pikchr/update.sh
+++ b/pkgs/by-name/pi/pikchr/update.sh
@@ -21,7 +21,7 @@ json_output=$(echo "$output" | gawk '/^{/{p=1} p')
 full_rev=$(echo "$json_output" | jq -r '.rev')
 new_rev="${full_rev:0:16}"  # Use 16-char prefix for consistency
 new_hash=$(echo "$json_output" | jq -r '.hash')
-commit_date=$(echo "$json_output" | jq -r '.date')
+commit_date=$(echo "$json_output" | jq -r '.date' | cut -dT -f1)
 
 # Fallback to current date if extraction fails
 if [ -z "$commit_date" ] || [ "$commit_date" = "null" ]; then

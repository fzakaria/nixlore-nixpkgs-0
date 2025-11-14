From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bluesky-pdsadmin: update patch against latest pds
Date: Fri, 14 Nov 2025 23:15:32 +0000
Message-ID: <461753.patch.de688da16bc7@nixpkgs.nixlore.dev>
In-Reply-To: <461753@nixpkgs.nixlore.dev>
References: <461753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461753/commits/de688da16bc73d6aca36bac8af408df00b842356
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/bluesky-pdsadmin/pdsadmin-offline.patch   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch b/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
index 0b3fbee916c3..bcae088eeac2 100644
--- a/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
+++ b/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
@@ -1,24 +1,24 @@
-diff --git a/pdsadmin.sh b/pdsadmin.sh
-index 913d2b4..b09c20c 100644
---- a/pdsadmin.sh
-+++ b/pdsadmin.sh
+diff --git i/pdsadmin.sh w/pdsadmin.sh
+index 505ada3..afc3265 100644
+--- i/pdsadmin.sh
++++ w/pdsadmin.sh
 @@ -15,16 +15,11 @@ if [[ "${EUID}" -ne 0 ]]; then
    exit 1
  fi
- 
+
 -# Download the script, if it exists.
 -SCRIPT_URL="${PDSADMIN_BASE_URL}/${COMMAND}.sh"
 -SCRIPT_FILE="$(mktemp /tmp/pdsadmin.${COMMAND}.XXXXXX)"
 +SCRIPT_FILE="NIXPKGS_PDSADMIN_ROOT/lib/pds/${COMMAND}.sh"
- 
+
 -if ! curl --fail --silent --show-error --location --output "${SCRIPT_FILE}" "${SCRIPT_URL}"; then
 +if ! [ -f "${SCRIPT_FILE}" ]; then
    echo "ERROR: ${COMMAND} not found"
    exit 2
  fi
- 
+
 -chmod +x "${SCRIPT_FILE}"
 -if "${SCRIPT_FILE}" "$@"; then
--  rm --force "${SCRIPT_FILE}"
+-  rm -f "${SCRIPT_FILE}"
 -fi
 +"${SCRIPT_FILE}" "$@"

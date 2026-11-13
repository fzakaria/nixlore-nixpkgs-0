From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auth_oidc: fix tests with home-assistant 2026.11
Date: Fri, 13 Nov 2026 09:13:29 +0000
Message-ID: <587567.patch.961415f8cca2@nixpkgs.nixlore.dev>
In-Reply-To: <587567@nixpkgs.nixlore.dev>
References: <587567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587567/commits/961415f8cca2b6a775d27d7a89ae2374b9eac1cd
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/auth_oidc/package.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
index f03a1d4d2704..279596dbc29f 100644
--- a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -32,6 +32,10 @@ buildHomeAssistantComponent rec {
       substituteInPlace "$f" \
         --replace-fail "from auth_oidc" "from custom_components.auth_oidc"
     done
+
+    # Home Assistant 2026.11 stores person data in PersonData dataclass instead of tuple
+    substituteInPlace tests/test_hass_auth_provider.py \
+      --replace-fail "hass.data[PERSON_DOMAIN][1]" "hass.data[PERSON_DOMAIN].storage_collection"
   '';
 
   env.npmDeps = fetchNpmDeps {

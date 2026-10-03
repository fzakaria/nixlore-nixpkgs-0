From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: add missing dashboard environment substitutions
Date: Sat, 03 Oct 2026 20:58:21 +0000
Message-ID: <569962.patch.ada566cf163e@nixpkgs.nixlore.dev>
In-Reply-To: <569962@nixpkgs.nixlore.dev>
References: <569962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569962/commits/ada566cf163e2ea6cd7e03b0747f7eb3c8cb371f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves an issue where there's a permanent banner showing `$NETBIRD_ANNOUNCEMENT`

Assisted-By: OpenAI Codex GPT-6.1 Sol
---
 .../services/networking/netbird/dashboard.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
index 4efe1f4dfba3..ab8fb2125582 100644
--- a/nixos/modules/services/networking/netbird/dashboard.nix
+++ b/nixos/modules/services/networking/netbird/dashboard.nix
@@ -60,6 +60,10 @@ in
           AUTH_AUDIENCE = "netbird";
           AUTH_CLIENT_ID = "netbird";
           AUTH_SUPPORTED_SCOPES = "openid profile email";
+          NETBIRD_AGENT_NETWORK_ENABLED = false;
+          NETBIRD_AGENT_NETWORK_ONLY = false;
+          NETBIRD_CLOUD = false;
+          NETBIRD_LICENSED = false;
           NETBIRD_TOKEN_SOURCE = "idToken";
           USE_AUTH0 = false;
         }
@@ -115,6 +119,10 @@ in
         AUTH_AUDIENCE = "netbird"; # must be set for your devices to be able to log in
         AUTH_CLIENT_ID = "netbird";
         AUTH_SUPPORTED_SCOPES = "openid profile email";
+        NETBIRD_AGENT_NETWORK_ENABLED = false;
+        NETBIRD_AGENT_NETWORK_ONLY = false;
+        NETBIRD_CLOUD = false;
+        NETBIRD_LICENSED = false;
         NETBIRD_TOKEN_SOURCE = "idToken";
         USE_AUTH0 = false;
       });
@@ -133,10 +141,21 @@ in
                 "$AUTH_REDIRECT_URI"
                 "$AUTH_SILENT_REDIRECT_URI"
                 "$AUTH_SUPPORTED_SCOPES"
+                "$NETBIRD_AGENT_NETWORK_ENABLED"
+                "$NETBIRD_AGENT_NETWORK_ONLY"
+                "$NETBIRD_ANALYTICS_EXCLUDED_EMAILS"
+                "$NETBIRD_ANNOUNCEMENT"
+                "$NETBIRD_AUTH_SERVICE_URL"
+                "$NETBIRD_CLOUD"
                 "$NETBIRD_DRAG_QUERY_PARAMS"
                 "$NETBIRD_GOOGLE_ANALYTICS_ID"
                 "$NETBIRD_GOOGLE_TAG_MANAGER_ID"
                 "$NETBIRD_HOTJAR_TRACK_ID"
+                "$NETBIRD_HUBSPOT_ONBOARDING_FORM_ID"
+                "$NETBIRD_HUBSPOT_PORTAL_ID"
+                "$NETBIRD_HUBSPOT_SIGNUP_FORM_ID"
+                "$NETBIRD_HUBSPOT_SURVEY_FORM_ID"
+                "$NETBIRD_LICENSED"
                 "$NETBIRD_MGMT_API_ENDPOINT"
                 "$NETBIRD_MGMT_GRPC_API_ENDPOINT"
                 "$NETBIRD_TOKEN_SOURCE"

From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] CI: Add Matrix notification action
Date: Sun, 03 Aug 2025 13:23:00 +0000
Message-ID: <430636.patch.4d61e14fce32@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/4d61e14fce32d3936a74d89672a2f5ad398baf53
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../.github/actions/notify-push/action.yml    | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/.github/actions/notify-push/action.yml

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/actions/notify-push/action.yml b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/actions/notify-push/action.yml
new file mode 100644
index 000000000000..80c89ea76664
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/actions/notify-push/action.yml
@@ -0,0 +1,20 @@
+name: 'Notify on Push'
+description: 'Notify Matrix room'
+
+inputs:
+  room:
+    description: 'Matrix Room ID'
+    required: true
+  token:
+    description: 'Matrix Token'
+    required: true
+  message:
+    description: 'Message to send'
+    required: true
+
+runs:
+  using: "composite"
+  steps:
+    - shell: bash
+      run: |
+        curl -s -XPOST -d "$( echo "${{ inputs.message }}" | jq -Rsc '{"msgtype": "m.text", "body":@text}' )" "https://matrix.org/_matrix/client/r0/rooms/%21${{ inputs.room }}/send/m.room.message?access_token=${{ inputs.token }}" > /dev/null

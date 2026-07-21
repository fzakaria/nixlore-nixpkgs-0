From: "Nadja Yang" <nadja@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.bonsai: depend on cohttp-async_5_3
Date: Tue, 21 Jul 2026 04:46:47 +0000
Message-ID: <544069.patch.320975f72f6d@nixpkgs.nixlore.dev>
In-Reply-To: <544069@nixpkgs.nixlore.dev>
References: <544069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544069/commits/320975f72f6da6aaf3fa96eedd0366f1db28c52a
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bonsai v0.17.0 constrains cohttp-async to
{>= "2.5.7" & < "3.0.0" | >= "5.1.1" & < "6.0.0"} - below 6.0.0 on
either alternative:
https://github.com/janestreet/bonsai/blob/e929674585a67818734b06e12ea328872d185970/bonsai.opam#L54
but the dependency list here names plain cohttp-async, now 6.2.1, on
the 6.x line since the cohttp 6 bump
(https://github.com/NixOS/nixpkgs/pull/411517). That same bump moved
cohttp_async_websocket and cohttp_static_handler to cohttp-async_5_3
(commits 5f50f17ecc, 638a237402), and bonsai also reaches
cohttp_async_websocket through async_rpc_websocket, so both cohttp
lines meet in bonsai's closure and the build aborts:

    Conflicting ocaml packages detected
    findlib: [WARNING] Package cohttp-async has multiple definitions
    in .../cohttp-async-5.3.1/META, .../cohttp-async-6.2.1/META

Use cohttp-async_5_3, matching cohttp_async_websocket and
cohttp_static_handler.

Assisted-by: Claude Code (Claude Fable 5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 6930d423a11e..8464e6ed2c5d 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -375,7 +375,10 @@ with self;
       async_extra
       async_rpc_websocket
       babel
-      cohttp-async
+      # bonsai.opam requires cohttp-async < 6.0.0; also avoids mixing both
+      # cohttp lines in one closure (async_rpc_websocket pulls in
+      # cohttp_async_websocket, which uses cohttp-async_5_3)
+      cohttp-async_5_3
       core_bench
       fuzzy_match
       incr_dom

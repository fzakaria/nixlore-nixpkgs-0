From: "kit-ty-kate" <kit-ty-kate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.3.0 -> 2.4.1
Date: Fri, 18 Jul 2025 17:16:47 +0000
Message-ID: <426371.c3090142038@nixpkgs.nixlore.dev>
In-Reply-To: <426371@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371#issuecomment-3090142038
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, could you rename `ocaml-modules/patch: 2.0.0 -> 3.0.0` to `ocamlPackages.patch: 2.0.0 -> 3.0.0`?

done

> `raylib` doesn't build with patch 3.0.0 though

if fixing raylib is required, the following patch should work just fine:
```
diff --git a/src/c/apply_patch.ml b/src/c/apply_patch.ml
index 2a74970..f4b3721 100644
--- a/src/c/apply_patch.ml
+++ b/src/c/apply_patch.ml
@@ -7,7 +7,7 @@ let patch file =
   let s = really_input_string patch_ic (in_channel_length patch_ic) in
   close_in patch_ic;
 
-  let patch = Patch.parse s |> List.hd in
+  let patch = Patch.parse ~p:1 s |> List.hd in
   let target =
     match patch.operation with
     | Edit (a, _) -> String.trim a
@@ -21,7 +21,7 @@ let patch file =
   print_endline ("patching " ^ target);
 
   let output =
-    match Patch.patch (Some input) patch with
+    match Patch.patch ~cleanly:true (Some input) patch with
     | Some output -> output
     | None -> failwith "Patch does not apply"
   in
```
Sent upstream in https://github.com/tjammer/raylib-ocaml/pull/60

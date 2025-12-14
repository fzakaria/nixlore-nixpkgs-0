From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: don't build with gtk3 by default
Date: Sun, 14 Dec 2025 13:15:25 +0000
Message-ID: <459808.c3650984266@nixpkgs.nixlore.dev>
In-Reply-To: <459808@nixpkgs.nixlore.dev>
References: <459808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459808#issuecomment-3650984266
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr fails to build with nixpkgs-review on x86_64 linux. Reproduced 3/3.
```
error:
       … while evaluating attribute 'olaris-server'
         at /home/daniel/.cache/nixpkgs-review/pr-459808-2/nixpkgs/lib/attrsets.nix:983:47:
          982|   */
          983|   nameValuePair = name: value: { inherit name value; };
             |                                               ^
          984|

       … while evaluating attribute 'broken'
         at /nix/store/w4z74n3ms3dvkzfi3aym8qmdf9phdq8h-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:45:26:
           44|         lib.nameValuePair (if output == "out" then name else "${name}.${output}") {
           45|           inherit exists broken;
             |                          ^
           46|           path = if !broken then maybePath.value else null;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a function to a string: «lambda remediate_allowlist @ /home/daniel/.cache/nixpkgs-review/pr-459808-2/nixpkgs/pkgs/stdenv/generic/check-meta.nix:237:56»
```

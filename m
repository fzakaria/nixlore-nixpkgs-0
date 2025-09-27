From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Sat, 27 Sep 2025 15:51:31 +0000
Message-ID: <440544.rc2384223008@nixpkgs.nixlore.dev>
In-Reply-To: <440544.rc2377042055@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.rc2377042055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r2384223008
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,724 @@
> [...]
> +    Special RON types are represented as attribute sets with a `_type` field:
> +    - Optional values: `{ _type = "ron-optional"; value = ...; }`
> +    - Characters: `{ _type = "ron-char"; value = "c"; }`
> +    - Enums: `{ _type = "ron-enum"; variant = "..."; value = [...]; }`
> +    - Maps: `{ _type = "ron-map"; value = [{ key = ...; value = ...; }, ...]; }`
> +    - Named structs: `{ _type = "ron-named-struct"; name = "..."; value = { ... }; }`
> +    - Tuples: `{ _type = "ron-tuple"; value = [...]; }`
> +    - Raw values: `{ _type = "ron-raw"; value = "..."; }`

I improved the documentation for the `raw` type to cover its uses.

Regarding your question, the parser generates `raw` values to prevent data loss on high-precision floats and to handle unsupported syntax without crashing.

The `raw` type is also useful when generating RON with `toRON`, as it allows a user to inject a pre-formatted raw string. This offers more flexibility for complex values or for syntax the builder doesn't support (which currently doesn't happen).

Similarly to: https://github.com/NixOS/nixpkgs/blob/7e246f7d3ac935bb920d6c72928a24b73536978e/lib/generators.nix#L885-L888

For me, it seems like a valuable feature. I'm open to other ideas if you have a different approach in mind.

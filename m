From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Wed, 11 Nov 2026 12:01:19 +0000
Message-ID: <584587.rc4537607375@nixpkgs.nixlore.dev>
In-Reply-To: <584587.patch.144729e93f06@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.patch.144729e93f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4537607375
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "commands::filesystem::tests::ls_table_output_renders_original_iso_modtime_in_local_timezone"
> +    "commands::filesystem::tests::tree_table_output_renders_indented_tree"
> +    "commands::search::tests::grep_table_output_renders_match_cards"
> +    "commands::search::tests::search_output_preserves_content_profile_and_retrieval_failures"
> +    "commands::search::tests::search_result_cards_render_categorized_find_response"
> +    "commands::search::tests::search_result_cards_render_ranked_scannable_rows"
> +    "config_wizard::wizard::tests::live_region_keeps_largest_input_rows_until_clear"
> +  ];

Rather than disabling these tests, would it be viable to add a preCheck hook that sets and exports `COLUMNS`, or do the same in the `env` attribute?  That should let us benefit from tests that make assumptions about the terminal size.

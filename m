From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatten-references-graph: add reorder DSL primitive for explicit flatten order
Date: Wed, 22 Jul 2026 04:52:11 +0000
Message-ID: <544325.rc3627554624@nixpkgs.nixlore.dev>
In-Reply-To: <544325.patch.08e6c0ae966b@nixpkgs.nixlore.dev>
References: <544325@nixpkgs.nixlore.dev> <544325.patch.08e6c0ae966b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544325#discussion_r3627554624
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/lib_test.py b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/lib_test.py
> @@ -197,3 +198,44 @@ def test_limit_layers_nothing_to_do(self):
> [...]
> +
> +    def test_reorder_extra_keys_appended_in_original_order(self):
> +        g1 = directed_graph([], ["A"])
> +        g2 = directed_graph([], ["B"])
> +        g3 = directed_graph([], ["C"])
> +        d = {"main": g1, "rest": g2, "extra": g3}
> +        result = reorder(["rest", "main"], d)
> +        self.assertEqual(list(result.keys()), ["rest", "main", "extra"])

To test that original order of extra keys is preserved we should have at least 2 extra keys

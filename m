From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatten-references-graph: add reorder DSL primitive for explicit flatten order
Date: Wed, 22 Jul 2026 04:53:36 +0000
Message-ID: <544325.rc3627560340@nixpkgs.nixlore.dev>
In-Reply-To: <544325.patch.08e6c0ae966b@nixpkgs.nixlore.dev>
References: <544325@nixpkgs.nixlore.dev> <544325.patch.08e6c0ae966b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544325#discussion_r3627560340
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/lib_test.py b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/lib_test.py
> @@ -197,3 +198,44 @@ def test_limit_layers_nothing_to_do(self):
> [...]
> +        d = {"main": g1, "rest": g2, "extra": g3}
> +        result = reorder(["rest", "main"], d)
> +        self.assertEqual(list(result.keys()), ["rest", "main", "extra"])
> +
> +    def test_reorder_non_dict_passthrough(self):
> +        graphs = [directed_graph([], ["A"]), directed_graph([], ["B"])]
> +        result = reorder(["rest", "main"], graphs)
> +        self.assertIs(result, graphs)

Wouldn't be better to make it an error?

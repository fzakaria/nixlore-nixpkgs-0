From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatten-references-graph: add reorder DSL primitive for explicit flatten order
Date: Sun, 26 Jul 2026 21:39:30 +0000
Message-ID: <544325.rc3653490641@nixpkgs.nixlore.dev>
In-Reply-To: <544325.rc3627560340@nixpkgs.nixlore.dev>
References: <544325@nixpkgs.nixlore.dev> <544325.rc3627560340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544325#discussion_r3653490641
X-GitHub-Login: h0nIg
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

The passthrough behavior is intentional for pipeline composability — flatten uses the same pattern (it calls .values()
on dicts, otherwise treats the input as a plain iterable). Since reorder sits in the same DSL and pipelines can be
composed with over/pipe, making it an error would break any pipeline where the input to that step isn't always a dict.
The silent no-op matches how the rest of the primitives handle mixed-type inputs.

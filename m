From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectl-df-pv: Not callable as `kubectl df-pv`
Date: Mon, 07 Dec 2026 21:21:25 +0000
Message-ID: <598679.c7496509588@nixpkgs.nixlore.dev>
In-Reply-To: <598679@nixpkgs.nixlore.dev>
References: <598679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598679#issuecomment-7496509588
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, yeah, it's rather obvious. thanks for making me look into it

```
nix-repl> lib.mapAttrs (name: value: value.meta.mainProgram) (lib.filterAttrs (name: value: (builtins.match "^kubectl-.*" name) != null) legacyPackages.x86_64-linux)
{
  kubectl-ai = "kubectl-ai";
  kubectl-cnpg = "kubectl-cnpg";
  kubectl-convert = "kubectl";
  kubectl-df-pv = "df-pv";
  kubectl-doctor = "kubectl-doctor";
  kubectl-evict-pod = "kubectl-evict-pod";
  kubectl-example = "kubectl-example";
  kubectl-explore = "kubectl-explore";
  kubectl-gadget = "kubectl-gadget";
  kubectl-graph = "kubectl-graph";
  kubectl-images = "kubectl-images";
  kubectl-kcl = "kubectl-kcl";
  kubectl-klock = «error: attribute 'mainProgram' missing»;
  kubectl-ktop = "kubectl-ktop";
  kubectl-linstor = "kubectl-linstor";
  kubectl-neat = "kubectl-neat";
  kubectl-node-shell = "kubectl-node_shell";
  kubectl-rabbitmq = "kubectl-rabbitmq";
  kubectl-rook-ceph = "kubectl-rook-ceph";
  kubectl-tree = "kubectl-tree";
  kubectl-validate = "kubectl-validate";
  kubectl-view-allocations = «error: attribute 'mainProgram' missing»;
  kubectl-view-secret = "kubectl-view_secret";
}
```
(ps: makes me wonder whether `kubectl-evict-pod` should be `kubectl-evict_pod` and `kubectl-rook-ceph` `kubectl-rook_ceph` respectively)

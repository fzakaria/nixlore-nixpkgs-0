From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-yaml: switch to maintained fork
Date: Thu, 11 Sep 2025 16:14:31 +0000
Message-ID: <441864.c3281675311@nixpkgs.nixlore.dev>
In-Reply-To: <441864@nixpkgs.nixlore.dev>
References: <441864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441864#issuecomment-3281675311
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although... nixpkgs-vet should be optional in the merge queue, IIRC. So maybe something is not working anyway.

Ah no, I mis-remembered. My reasoning was different: If you bypass nixpkgs-vet, you won't run the merge queue anyway. So a temporary failure of nixpkgs-vet is still something that can happen.

We should try to do two things:
- Maybe check for that temporary failure somehow and automatically re-run nixpkgs-vet. (Of course fixing that thing would be even better, but we don't know why it happens...)
- Certainly fail the required status check explicitly if any of the jobs fails.

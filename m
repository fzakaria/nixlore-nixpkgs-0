From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 20:01:41 +0000
Message-ID: <506700.c4209230754@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4209230754
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for descending into the rabbit hole of `textlive` packages!
> 
> Considering the complexity, could we also add some evaluation tests to ensure that the arguments can be overridden as expected?

Not exactly what you asked, but I modified the texdoc test to use `.overrideAttrs { withDocs = true; }`, so it will fail if the override does not work as intended. I have also removed the extra `ps.luatex` *without checking*, there's a small chance that the new test will fail because of that (I don't remember any more, but I think `ps.luatex` was added before we had all shebangs dutifully patched, and it should not be required now).

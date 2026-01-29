From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Thu, 29 Jan 2026 22:22:29 +0000
Message-ID: <454333.c3820733570@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3820733570
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mostly-automatic annotation of sources with appropriate pURLs is very desirable. The strongest argument is that otherwise we don't have that structured data to work with downstream. I agree with @raboof that a smaller scope of just enabling (and surely also checking) the annotation would already get us a step forward. Whoever really needs to read those annotations will then be able to do so.
> 
> What I don't fully understand is how `meta` depending on `src.meta` is a big problem, except that there are packages where it's just broken. Those can be fixed, no? And having more checks during CI is always good.
> 
> I understand the evaluation time concern, but in a sense that is a deployment issue. There's nothing _in principle_ speaking against distributing Nixpkgs sources just for derivations, with all the metadata expressions stripped and all the attributes packed into one file, and shipping the metadata with a database such as `nix-index`.

@pombredanne asked me to compile a demo, i demonstrated which data can get extracted with this patch some time ago: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3389895319

https://github.com/sap-contributions/nixpkgs-purl-demo/

out of 10238 python packages (12485 first and n-level-derivations), 10574 are identifiable out of the box. nearly 17% have a homepage different to the source location

focussing on the python derivations only, you can achieve 97% of purl match rate out of the box (302 out of 9648).

a rough list of packages and their purl: https://github.com/sap-contributions/nixpkgs-purl-demo/blob/main/data-name.txt

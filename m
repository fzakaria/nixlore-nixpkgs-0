From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Wed, 03 Dec 2025 14:18:19 +0000
Message-ID: <467150.c3607088837@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#issuecomment-3607088837
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @HHR2020 I have a feeling that it's because we didn't do the inclusion of lock file in the appropriate way. The whole point of Nix is about reproducibility, there's no way that CI is "stricter" (everything should be strict).

The current way of lock file inclusion is not appropriate as it triggers [import from derivation](https://nix.dev/manual/nix/2.26/language/import-from-derivation), which is enabled by default but not allowed in nixpkgs because it slows down the evaluation.

Finally I found a solution in nixpkgs manual, it turns out that [fetchCargoVendor](https://nixos.org/manual/nixpkgs/unstable/#vendoring-of-dependencies) allows patching.

> Also, it might be a good idea to ask if Adobe/Saxonica are willing to maintain the dependencies.

The 2 dependencies are quite easy to maintain(as bots will help making update prs; it would be better if Saxonica distribute a source package instead of wheels though). Asking upstream developer to maintain sounds odd to me if they don't use nix, but it's good to hear that Saxonica devs are responsive.

So, I think this pr is ready, but we need to wait until #454434 [gets into master](https://nixpk.gs/pr-tracker.html?pr=454434)

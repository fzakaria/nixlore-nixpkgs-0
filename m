From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: assertion is too restrictive (especially since `entryManagement.migrations`)
Date: Tue, 06 Oct 2026 15:17:32 +0000
Message-ID: <570809.c6019404000@nixpkgs.nixlore.dev>
In-Reply-To: <570809@nixpkgs.nixlore.dev>
References: <570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570809#issuecomment-6019404000
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use provision and don't tend to work on it. I'd encourage you to open a PR if you want to change assertions here. I won't be fixing this.
> 
> My recommendations continues to be to use the tooling upstream gives us. Now that we have entry management, I would direct users to that. Looking at their docs those migrations definitely can remove users/groups by setting the state to absent. If you asked me I'd either make the two methods mutually exclusive or deprecate provision, but that's likely an unpopular opinion.

The two tools do not provide the same features (especially with OAuth). And the two tools are by no means mutually exclusive

I suspected it was up to me to open a PR to make the change, but I wanted to discuss it first to get an outside opinion. However, if I do open a PR, it would be to remove this assertion because, aside from entry management, it remains too restrictive for the persons and groups that *Kanidm* creates by default (e.g., `admin` and `idm_admin`). It’s just that this issue is more clearly visible with entry management

---

I'm going to try to discuss this on the Kanidm Matrix to see if the features offered by `kanidm-provision` can be fully simulated using entry management. But in any case, it wouldn't be included in this version (1.11)

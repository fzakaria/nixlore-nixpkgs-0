From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 3 - 2026-01-25
Date: Thu, 05 Feb 2026 10:08:02 +0000
Message-ID: <483601.c3852499842@nixpkgs.nixlore.dev>
In-Reply-To: <483601@nixpkgs.nixlore.dev>
References: <483601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483601#issuecomment-3852499842
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're running into a deadlock here.
- notebook, even on the latest main [depends on **tinycss2 <1.5.0**].(https://github.com/jupyter/notebook/blob/main/pixi.lock#L963)
- To resolve the weasyprint ssrf [CVE-2025-68616](https://github.com/advisories/GHSA-983w-rhvv-gwmv), weasyprint was updated to v68 and this update was backported in https://github.com/NixOS/nixpkgs/pull/481900. Weasyprint in v68 however [requires **tinycss2 >=1.5.0**](https://github.com/Kozea/WeasyPrint/blob/v68.0/pyproject.toml#L18).

I'll try whether we can patch weasyprint to use a tinycss2 version <1.5.0.

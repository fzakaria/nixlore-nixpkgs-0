From: "LambdaP" <LambdaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero: crashes while indexing stored HTML attachments
Date: Wed, 09 Sep 2026 09:20:48 +0000
Message-ID: <561292.c5599509368@nixpkgs.nixlore.dev>
In-Reply-To: <561292@nixpkgs.nixlore.dev>
References: <561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561292#issuecomment-5599509368
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest short-term fix would be to pin Firefox ESR 140.14 when building Zotero 10.0.1. I tried asking Zotero if they would consider patching their blob ingestion code so that this doesn't crash with Firefox ESR 140.15 (my post on the Zotero forums is pending approval), but they explicitly say that they don't accept bug reports for non-standard builds (which is the case of #556757 since it bundles Firefox ESR 140.15 instead of 140.14), so I don't know if they'll do it.

On the long term, I'm not sure what's the best solution. We could ship a patched Zotero, but that's messy, or make sure that `nixpkgs` always ships the canonical Zotero build, or something else.

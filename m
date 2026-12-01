From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-11-29
Date: Tue, 01 Dec 2026 04:56:51 +0000
Message-ID: <595040.c7301264381@nixpkgs.nixlore.dev>
In-Reply-To: <595040@nixpkgs.nixlore.dev>
References: <595040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595040#issuecomment-7301264381
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into it. Looks like the upgrade script may need to be adjusted before the next sync. It picked up a cycle from a template directory https://github.com/typst/packages/blob/ed260b264274a57d18c74f54ab1d3b4605563507/packages/preview/zettyp-core/0.1.0/template/.zettypst/lib.typ#L1 (and the LSP depends on core)

There's this .ignore file https://github.com/typst/packages/blob/main/packages/preview/zettyp-core/0.1.0/.ignore
I'm unsure if we are supposed to read that, or something was accidentally included.

From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toINI: allow duplicate sections
Date: Wed, 24 Dec 2025 12:39:09 +0000
Message-ID: <473681.c3689696567@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681#issuecomment-3689696567
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having duplicate names/sections/... is not well defined in the standard.

our output will mostly be parsed by other programs, so having multiple sections can result in e.g. parser ignoring sections. We should prevent this.

https://en.wikipedia.org/wiki/INI_file#Duplicate_names

my concern, why only have multiple sections? why not also multiple variables? if we consider having this, we should be prepared for both

i agree with @ambroisie we should have a separate option for this, because it is not defined well:

> Most implementations only support having one property with a given name in a section. The second occurrence of a property name may cause an abort, it may be ignored (and the value discarded), or it may override the first occurrence (with the first value discarded). Some programs use duplicate property names to implement multi-valued properties.
> Interpretation of multiple section declarations with the same name also varies. In some implementations, duplicate sections simply merge their properties, as if they occurred contiguously. Others may abort, or ignore some aspect of the INI file.

From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Thu, 19 Feb 2026 21:32:37 +0000
Message-ID: <491472.c3930230105@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3930230105
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, scratch that. I'd prefer to keep this incremental.

1. I've removed `argostranslate.translate` from `pythonImportsCheck`. 
2. Once we bump to 1.11.0, this will be a non-issue, spaCy dependency or no because:
   1. The chunk type [defaults to](https://github.com/argosopentech/argos-translate/blob/63b84ecb46c740c7a7c066d58636434d3e893ebf/argostranslate/settings.py#L209) "ARGOSTRANSLATE".
   2. argostranslate will no longer download the spaCy model [unless the chunk type is SPACY](https://github.com/argosopentech/argos-translate/blob/63b84ecb46c740c7a7c066d58636434d3e893ebf/argostranslate/sbd.py#L32).

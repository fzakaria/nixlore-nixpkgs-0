From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 08:17:55 +0000
Message-ID: <547458.c5140823796@nixpkgs.nixlore.dev>
In-Reply-To: <547458@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#issuecomment-5140823796
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching these.

1. I added a comment above `patchJpdfium` documenting the x86_64 failure, the architecture scope, both upstream references, and the removal condition once Stirling-PDF moves beyond jpdfium 1.0.2.

2. I checked both native 1.0.2 JARs directly from the generated Gradle dependency cache. The results are:

```
ET_DYN RW- R-- RW- libicudata-arm64.so.74
ET_DYN RWX R-- RW- libicudata-x64.so.74
```

`readelf -lW` likewise reports `GNU_STACK ... RW` for arm64 and `GNU_STACK ... RWE` for x86_64. Therefore the workaround remains intentionally x86_64-only.

The updated commit is `3089407463b4`; both `stirling-pdf` and the core-flavor `stirling-pdf-desktop` derivations still build successfully.

Automation disclosure: this reply was drafted with assistance from OpenCode using GPT-5.6 Sol and manually verified against the package sources and extracted ELF headers.

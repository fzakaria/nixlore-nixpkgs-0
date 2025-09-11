From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Thu, 11 Sep 2025 12:46:21 +0000
Message-ID: <442017.c3280466557@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-3280466557
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How important is being able to set :BOOL automatically?

The flag would be more human-readable. If `cmakeDefinitionTypes[WITH_FOO]=BOOL` is set, the resulting flag would be `-DWITH_FOO:BOOL=ON` instead of `-DWITH_FOO=1` (or `-DWITH_FOO:BOOL=OFF` instead of `-DWITH_FOO=`)

In the mean time, I'm also considering if we should auto-convert
```
{
  # WITH_FOO takes, e.g., "auto", true-like, and false-like
  cmakeDefinitions.WIITH_FOO = true;
  cmakeDefinitionTypes.WITH_FOO = "STRING";
}
```

to `cmakeDefinitions[WITH_FOO]=ON` (instead of  `cmakeDefinitions[WITH_FOO]=""`).

Update: Just implemented the above feature.

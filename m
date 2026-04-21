From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pkgs.formats.toml:_cryptic_=E2=80=9CError_writing_TOML:_une?= =?utf-8?q?xpected_primitive_type_=E2=80=A6=E2=80=9D_when_list_mixes_strin?= =?utf-8?q?gs_and_attrsets_(yj_backend)?=
Date: Tue, 21 Apr 2026 09:11:18 +0000
Message-ID: <511970.c4287309071@nixpkgs.nixlore.dev>
In-Reply-To: <511970@nixpkgs.nixlore.dev>
References: <511970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511970#issuecomment-4287309071
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a workaround for this

```nix
      languageServers = l.language-servers or [ ];
      usesInlineTables = lib.any lib.isAttrs l.languageServers;
      normalizedLanguageServers =
        if usesInlineTables then
          lib.map (s: if lib.isAttrs s then s else { name = s; }) languageServers
        else
          languageServers;
```

From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: Add Java crypto module for ECC HTTPS
Date: Mon, 01 Dec 2025 10:34:33 +0000
Message-ID: <465985.c3595806050@nixpkgs.nixlore.dev>
In-Reply-To: <465985@nixpkgs.nixlore.dev>
References: <465985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465985#issuecomment-3595806050
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does JAVA_TOOL_OPTIONS work for you?
> 
> I still feel it quite absurd to set flags at build time just to get a specific proxy

@Aleksanaa  Yes that works like a charm, thank you. I then found the underlying problem: Our corporate proxy was using elliptic curves during the ssl handshake and the corresponding java module was missing in the used minimal jre. So I adapted this pr and added the ec crypto module to fix it. What do you think?

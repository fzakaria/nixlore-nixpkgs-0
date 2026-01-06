From: "jakubpawlowicz" <jakubpawlowicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Tue, 06 Jan 2026 12:49:06 +0000
Message-ID: <435169.c3714583416@nixpkgs.nixlore.dev>
In-Reply-To: <435169@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#issuecomment-3714583416
X-GitHub-Login: jakubpawlowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried running it locally and had to prevent kotlin-lsp.sh from trying to chmod java binary with:

```
  postInstall = ''
    substituteInPlace $out/lib/kotlin-lsp/kotlin-lsp.sh \
      --replace 'chmod +x "$LOCAL_JRE_PATH/bin/java"' '# chmod removed for NixOS'
  '';
```

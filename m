From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: set mac signing identity to null
Date: Sun, 10 Aug 2025 16:06:43 +0000
Message-ID: <432381.c3172738936@nixpkgs.nixlore.dev>
In-Reply-To: <432381@nixpkgs.nixlore.dev>
References: <432381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432381#issuecomment-3172738936
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked via github-actions and this is the message without this PR:
```
   • skipped macOS application code signing  reason=Identity name is specified, but no valid identity with this name in the keychain identity=Liang Guo allIdentities=     0 identities found
                                                 Valid identities only
      0 valid identities found
```

the same thing happens with both `x86_64-darwin` and `aarch64-darwin`

I guess the failure only happens if we have a valid signing identity.

---

But after this PR, this is the message:

```
   • skipped macOS code signing  reason=identity explicitly is set to null
```

So I think this is working fine.

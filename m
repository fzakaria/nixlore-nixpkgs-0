From: "hellerbarde" <hellerbarde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: saving password fails
Date: Sat, 23 Aug 2025 23:02:07 +0000
Message-ID: <428545.c3217464540@nixpkgs.nixlore.dev>
In-Reply-To: <428545@nixpkgs.nixlore.dev>
References: <428545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428545#issuecomment-3217464540
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for me, the issue was that somehow, prusa-slicer created many entries and none of them were being displayed in KWalletManager. 
To fix it (for now, the login at least suvived two program restarts.) I used this:

```shell
secret-tool clear service PrusaSlicer/PrusaAccount/tokens
```

To check if you also have many (stale) tokens lying around:
```shell
secret-tool search --all "service" "PrusaSlicer/PrusaAccount/tokens"
```

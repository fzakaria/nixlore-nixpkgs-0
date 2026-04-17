From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: will not launch
Date: Fri, 17 Apr 2026 21:56:31 +0000
Message-ID: <510433.c4271539850@nixpkgs.nixlore.dev>
In-Reply-To: <510433@nixpkgs.nixlore.dev>
References: <510433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510433#issuecomment-4271539850
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is. If you set `QTWEBENGINE_FORCE_USE_GBM=0` as suggested [here](https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4248663189) this issue doesn't present itself anymore, just confirmed it myself with qutebrowser.

Until this gets fixed, you can add the following to your config so you don't have to set the flag manually each time:

```NIX
environment.sessionVariables = {
  # https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4248663189
  QTWEBENGINE_FORCE_USE_GBM = "0";
};
```

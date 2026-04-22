From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: COSMIC desktop launches VSCode without new privileges
Date: Wed, 22 Apr 2026 17:51:15 +0000
Message-ID: <509500.c4298715279@nixpkgs.nixlore.dev>
In-Reply-To: <509500@nixpkgs.nixlore.dev>
References: <509500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509500#issuecomment-4298715279
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RSWilli Can you confirm if adding the following to your NixOS config remediates this issue or not?
```
{
  security.wrappers."polkit-agent-helper-1" = {
    setuid = true;
    owner = "root";
    group = "root";
    source = "${config.security.polkit.package.out}/lib/polkit-1/polkit-agent-helper-1";
  };
}
```

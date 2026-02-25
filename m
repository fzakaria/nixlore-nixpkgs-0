From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: biboumi: Service fails with "Failed to open database file"
Date: Wed, 25 Feb 2026 01:07:02 +0000
Message-ID: <493443.c3955771427@nixpkgs.nixlore.dev>
In-Reply-To: <493443@nixpkgs.nixlore.dev>
References: <493443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493443#issuecomment-3955771427
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems similar to https://github.com/NixOS/nixpkgs/issues/258793

I was able to get the service working by changing the systemd service config like the following

```
  systemd.services.biboumi.serviceConfig = {
      RootDirectoryStartOnly = lib.mkForce false;
      RootDirectory = lib.mkForce "";
      BindPaths = lib.mkForce [];
      BindReadOnlyPaths = lib.mkForce [];
  };
```

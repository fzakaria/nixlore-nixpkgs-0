From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Mon, 10 Aug 2026 22:57:40 +0000
Message-ID: <492872.rc3754042101@nixpkgs.nixlore.dev>
In-Reply-To: <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3754042101
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix

Maybe you could inject the version information into the `gitversion.txt` file that the build process expects to be able to create?


```suggestion

postPatch = ''
  echo "unknownCommit\n${src.tag}" > UndertaleModLib/gitversion.txt
'';

```

Ref https://github.com/UnderminersTeam/UndertaleModTool/blob/0324d3334fa4dd40e884dfaba3417e5b7bcb4e40/UndertaleModLib/UndertaleModLib.csproj#L107 and https://github.com/UnderminersTeam/UndertaleModTool/blob/0324d3334fa4dd40e884dfaba3417e5b7bcb4e40/UndertaleModLib/Util/GitVersion.cs#L17-L46

Seems like it's currently only used here: https://github.com/UnderminersTeam/UndertaleModTool/blob/0324d3334fa4dd40e884dfaba3417e5b7bcb4e40/UndertaleModTool/MainWindow.xaml.cs#L213, but `unknown` fits exactly within 7 characters so the output probably looks reasonable :)

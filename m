From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 16:22:15 +0000
Message-ID: <451926.rc2429764159@nixpkgs.nixlore.dev>
In-Reply-To: <451926.patch.17eb6dcb27d2@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev> <451926.patch.17eb6dcb27d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#discussion_r2429764159
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -65,12 +66,6 @@ jobs:
>                '.github/workflows/test.yml',
>              ].includes(file))) core.setOutput('pr', true)
>  
> -            if (files.some(file => [
> -              '.github/workflows/eval.yml',

`eval.yml` should be added to the `setOutput('merge-group')` list above.

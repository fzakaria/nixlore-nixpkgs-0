From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Mon, 26 Jan 2026 16:50:58 +0000
Message-ID: <475732.c3800607259@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3800607259
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently unable to update my NixOS stable system due to `error: aws-sam-translator-1.103.0 not supported for interpreter python3.14`
> 
> Hydra didn't fail https://status.nixos.org/ Which doesn't make sense to me

@Malix-Labs That means it's been marked as disabled for 3.14:

```sh
  pname = "aws-sam-translator";
  version = "1.103.0";
  pyproject = true;

  # https://github.com/aws/serverless-application-model/issues/3831
  disabled = pythonAtLeast "3.14";
```

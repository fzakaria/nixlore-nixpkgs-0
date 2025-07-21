From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rabbitmq-server
Date: Mon, 21 Jul 2025 20:30:25 +0000
Message-ID: <427232.c3098637338@nixpkgs.nixlore.dev>
In-Reply-To: <427232@nixpkgs.nixlore.dev>
References: <427232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427232#issuecomment-3098637338
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like this started failing since the staging merge in b47d4f01d4213715a1f09b999bab96bb6a5b675e.

When I strip the 3-line header, the new rabbitmqctl indeed does not appear to be a valid zipfile:

```
$ file rabbitmqctl-old-working.zip 
rabbitmqctl-old-working.zip: Zip archive data, at least v2.0 to extract, compression method=deflate
$ file rabbitmqctl-new.zip 
rabbitmqctl-new.zip: Zip archive data, at least v2.0 to extract, compression method=[0x5af5]
```

(`unzip` cannot unzip the new one, but can unzip the old one)

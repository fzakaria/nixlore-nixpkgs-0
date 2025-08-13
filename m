From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `amazon-q-cli`: possible wrong upstream source
Date: Wed, 13 Aug 2025 18:11:27 +0000
Message-ID: <433445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433445
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there!

This is a bit of a strange issue to open, but I noticed something odd when following the AWS documentation for Q Developer CLI regarding [custom agents](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/command-line-custom-agents.html). I was trying to configure them and noticed that the subcommand is not available from the package. I tried a few things to understand the issue, including updating the package to the latest (1.13.3) version via an overlay, but without success.

To keep it short: the current `amazon-q-cli` package in nixpkgs fetches its source from the `aws/amazon-q-developer-cli-autocomplete` repository. However, AWS maintains two separate upstream repositories:
- `aws/amazon-q-developer-cli`
- `aws/amazon-q-developer-cli-autocomplete`

I am quite confused, but building from the former upstream repo appears to produce a package with the custom agents feature.

While searching through AWS’s repos, I also found https://github.com/aws/amazon-q-developer-cli/issues/2383.

What should we do? [This documentation page](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/command-line-contributing.html) points to `aws/amazon-q-developer-cli`.

Maintainer: @jamesward

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433445

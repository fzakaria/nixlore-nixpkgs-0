From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Thu, 18 Sep 2025 15:32:31 +0000
Message-ID: <444040.c3308153529@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3308153529
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'd actually want to remove the host key support in user-data completely. It's a terrible hack to store long lived private key material in the user data. 

I've been musing writing an SSH CA for AWS that signs the host key iff it can provide the CA a valid [EC2 Identity Role](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/iam-roles-for-amazon-ec2.html) credential to the CA as an alternative instead.

This is also what AWS SSM uses for host identity verification.

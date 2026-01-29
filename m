From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Jan 2026 15:29:11 +0000
Message-ID: <482818.c3818416501@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-3818416501
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern is about the interface we expose for downstream consumer to build their own variant.

1. usev110Api and usev114Api mutually exclusive (yes we can build with both enabled but only one take effect), so i would recommend a new buildOption defaultApiVersion
2. enableShared/enableStatic looks a bit more duplicated having both 

Now i agree that change the recipe in old hdf5-1.14 would be a hard job and does not benefit much. Having a new hdf5-2.0.0 package independent of hdf5-1.14 seem like easier solution for migration.

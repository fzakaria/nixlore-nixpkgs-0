From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Tue, 02 Jun 2026 13:55:52 +0000
Message-ID: <526834.c4603107773@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4603107773
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finished bisecting this morning, It said:

```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
4fa909c6b11fd819e1e6d62dc81d384402f30d72
5db7433f896deb9dea2170f5ee2dc6a9468ce8a0
113740e2dd5815626b16e0970689abf3c4d2e98a
b78327c37e43f618d1626f88ead26a93a32b2056
656a0ddcb8f0bc37948994acc1a9104a81304575
982b4c005eb2feea0ae636ff0d5bb7fbec856d75
1ed25efc28f1b2bbc5921bfab521e22d5b5f3ab3
563b5221d51a43309768c9dd052a0ebe0b14b2bd
12a5e10fa3a718d5aaddd97aced84ab2712d9e6a
2893f5404e58fb4fa8b8a17485a23451ff8e8d38
6bbae4f5ecefa7b23cd3747b88f48c81a51bbc86
fddc18043c00cf3b9e1bf56ea24b3873729737db
55e5bce1fe0befd7524677f8ef91d7276c4f6199
e77f6b0afefb3f8b7b899969b487590c824ae035
20eadfaaed442feedfc8ba9cd0e57d23522e1c59
2b8d479c41dcceeb88b9524fafdf0d382e955047
94769fa4909c956bdd897af6cc3defe775d3d83b
We cannot bisect more!
```

Looking at these commits, they are all "(package): fix build with gcc15". One of them is openjdk{8,11}. This makes me suspect that 94769fa4909c openjdk{8,11}: fix build with gcc15 (#471069) is the commit at fault.

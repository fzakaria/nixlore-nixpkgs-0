From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: assimp (on zen5)
Date: Fri, 05 Sep 2025 04:56:15 +0000
Message-ID: <440270.c3257064510@nixpkgs.nixlore.dev>
In-Reply-To: <440270@nixpkgs.nixlore.dev>
References: <440270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440270#issuecomment-3257064510
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fact that it's failing on a matrix test indicates that it's likely a compiler bug, considering znver5's optimizations are mostly to do with vector instructions. 

```
TEST_F(AssimpAPITest_aiMatrix3x3, aiMatrix3FromToTest) {
    // Use predetermined vectors to prevent running into division by zero.
    const auto from = aiVector3D(1,2,1).Normalize(), to = aiVector3D(-1,1,1).Normalize();
    aiMatrix3x3::FromToMatrix(from, to, result_cpp);
    aiMatrix3FromTo(&result_c, &from, &to);
    EXPECT_EQ(result_cpp, result_c);
}
```

i'd wager this is an upstream or gcc bug.

From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creduce: fix build with gcc15; migrate to by-name
Date: Sun, 10 May 2026 16:21:44 +0000
Message-ID: <518263.c4415759787@nixpkgs.nixlore.dev>
In-Reply-To: <518263@nixpkgs.nixlore.dev>
References: <518263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518263#issuecomment-4415759787
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would there be interest in also vendoring / applying the patches that make it work with more modern LLVMs?  I've been carrying locally...
```
    # LLVM 19 (breaks 18, I presume)...                                                                                                                                                                                                                                                                                      
    (fetchpatch {                                                                                                                                                                                                                                                                                                            
      url = "https://github.com/csmith-project/creduce/pull/285.patch";                                                                                                                                                                                                                                                      
      hash = "sha256-uEkPOeRyrojjH+BCSr/jkOkJazg9zZU/BLn+RTIzHjs=";                                                                                                                                                                                                                                                          
    })                                                                                                                                                                                                                                                                                                                       
    # ... and 20 (PR 287, but that folded in the above) ...                                                                                                                                                                                                                                                                  
    (fetchpatch {                                                                                                                                                                                                                                                                                                            
      url = "https://github.com/csmith-project/creduce/commit/62bd78d6d621faca246a1b2b659b75bf721aa184.patch";                                                                                                                                                                                                               
      hash = "sha256-xl9hTCgp37fRqhiYC7T/XuZkpZ3C55IZ6dSPmM81UCg=";                                                                                                                                                                                                                                                          
    })                                                                                                                                                                                                                                                                                                                       
    # ... and 21 ...                                                                                                                                                                                                                                                                                                         
    (fetchpatch {                                                                                                                                                                                                                                                                                                            
      url = "https://github.com/csmith-project/creduce/pull/289.patch";                                                                                                                                                                                                                                                      
      hash = "sha256-xVr6maRSVcFuK7wHiA/4DmOvmt9+aZnjYxiJ04xTbWQ=";                                                                                                                                                                                                                                                          
    }) 
```

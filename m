From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.10 -> 1.10.11
Date: Wed, 11 Mar 2026 23:57:55 +0000
Message-ID: <498871.c4042978734@nixpkgs.nixlore.dev>
In-Reply-To: <498871@nixpkgs.nixlore.dev>
References: <498871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498871#issuecomment-4042978734
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a BLAS test error:

```
julia>     gc                                              |       50                      50     34.8s                                                                                                                                                                                                                        
julia>     stress                                          |      118                     118      7.8s                                                                                                                                                                                                                        
julia>     FAILURE                                                                                                                                                                                                                                                                                                             
julia>                                                                                                                                                                                                                                                                                                                         
julia> The global RNG seed was 0x58864f8ed85997df937b9086fc7b5b52.                                                                                                                                                                                                                                                             
julia>                                                                                                                                                                                                                                                                                                                         
julia> Error in testset LinearAlgebra/blas:                                                                                                                                                                                                                                                                                    
julia> Test Failed at /nix/store/22dypsp03zm6421z8ws5n44c10ahs4x8-julia-1.10.11/share/julia/stdlib/v1.10/LinearAlgebra/test/blas.jl:712                                                                                                                                                                                        
julia>   Expression: BLAS.axpy!(α, a, copy(b)) ≈ α * a + b                                                                                                                                                                                                                                                                     
julia>    Evaluated: ComplexF64[1.9330187934128453 - 8.970730564994865im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8
611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im] ≈ ComplexF64[-0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 
- 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im]                         
julia>                                                                                                                                                                                                                                                                                                                         
julia> ERROR: LoadError: Test run finished with errors                                                                                                                                                                                                                                                                         
julia> in expression starting at /nix/store/22dypsp03zm6421z8ws5n44c10ahs4x8-julia-1.10.11/share/julia/test/runtests.jl:95                                                                                                                                                                                                     
```

I've seen this sort of thing be hardware-dependent before. This is on my `Intel i9-13900K`, I'll try on a different machine...

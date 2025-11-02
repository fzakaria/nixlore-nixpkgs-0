From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idris2: 0.7.0 -> 0.8.0, idris2Packages.idris2Lsp: 2024-01-21 -> 2025-09-10
Date: Sun, 02 Nov 2025 23:28:19 +0000
Message-ID: <457345.c3478486569@nixpkgs.nixlore.dev>
In-Reply-To: <457345@nixpkgs.nixlore.dev>
References: <457345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457345#issuecomment-3478486569
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated the LSP and LSP lib to their latest commits
>
> ```
> lsp-lib>  1/49: Building Data.OneOf (src/Data/OneOf.idr)
> lsp-lib>  2/49: Building Data.Hex (src/Data/Hex.idr)
> lsp-lib>  3/49: Building Data.URI (src/Data/URI.idr)
> lsp-lib>  4/49: Building Language.JSON.Interfaces (src/Language/JSON/Interfaces.idr)
> lsp-lib>  5/49: Building Language.LSP.Message.Derive (src/Language/LSP/Message/Derive.idr)
> lsp-lib> Error: While processing right hand side of bindvar. When unifying:
> lsp-lib>     Name -> TTImp
> lsp-lib> and:
> lsp-lib>     String -> TTImp
> lsp-lib> Mismatch between: Name and String.
> lsp-lib>
> lsp-lib> Language.LSP.Message.Derive:54:11--54:27
> lsp-lib>  50 | var : Name -> TTImp
> lsp-lib>  51 | var = IVar EmptyFC
> lsp-lib>  52 |
> lsp-lib>  53 | bindvar : String -> TTImp
> lsp-lib>  54 | bindvar = IBindVar EmptyFC
> lsp-lib>                 ^^^^^^^^^^^^^^^^
> lsp-lib>
> lsp-lib> Error: While processing right hand side of deriveToJSON. When unifying:
> lsp-lib>     FC
> lsp-lib> and:
> lsp-lib>     WithFC IClaimData
> lsp-lib> Mismatch between: FC and WithFC IClaimData.
> lsp-lib>
> lsp-lib> Language.LSP.Message.Derive:104:27--104:34
> lsp-lib>  100 |                    then `(JObject $ [MkPair ~(primStr $ show $ stripNs n) (JObject $ catMaybes ~rhs)])
> lsp-lib>  101 |                    else `(JObject $ catMaybes ~rhs)
> lsp-lib>  102 |       let lhs = `(~(var funName) ~(applyBinds (var conName) (reverse bindNames)))
> lsp-lib>  103 |       pure $ patClause lhs rhs
> lsp-lib>  104 |     let funclaim = IClaim EmptyFC MW Export [Inline] (MkTy EmptyFC EmptyFC funName `(~(var name) -> JSON))
> lsp-lib>                                  ^^^^^^^
> lsp-lib>
> lsp-lib> Error: While processing right hand side of deriveFromJSON. When unifying:
> lsp-lib>     FC
> lsp-lib> and:
> lsp-lib>     WithFC IClaimData
> lsp-lib> Mismatch between: FC and WithFC IClaimData.
> lsp-lib>
> lsp-lib> Language.LSP.Message.Derive:174:27--174:34
> lsp-lib>  170 |     let clauses = if opts.tagged
> lsp-lib>  171 |                      then (uncurry patClause <$> clauses)
> lsp-lib>  172 |                      else [patClause `(~(var funName) (JObject ~(bindvar $ show argName)))
> lsp-lib>  173 |                                      (foldl (\acc, x => `(~x <|> ~acc)) `(Nothing) (snd <$> clauses))]                     lsp-lib>  174 |     let funClaim = IClaim EmptyFC MW Export [Inline] (MkTy EmptyFC EmptyFC funName `(JSON -> Maybe ~(var name)))           lsp-lib>                                  ^^^^^^^
> lsp-lib>
> ```
Was that error before or after you updated the LSP commit? This was my next step as well and updating the commit does fix things (though both the LSP server and LSP-lib needed to be updated at the same time). I've pushed that commit now.

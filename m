From: "Alex Tunstall" <alex@tunstall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.microhs: 0.15.4.0 -> 0.16.8.0
Date: Thu, 03 Dec 2026 05:03:18 +0000
Message-ID: <596914.patch.a232af5a5f87@nixpkgs.nixlore.dev>
In-Reply-To: <596914@nixpkgs.nixlore.dev>
References: <596914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596914/commits/a232af5a5f872e083686aa0c6c2403b41de56f24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed19769ae9711c84aceb42870bb407f46164aa58)
---
 .../compilers/microhs/0.15.4.0.nix            |   4 -
 .../compilers/microhs/0.16.8.0.nix            |   4 +
 pkgs/development/compilers/microhs/common.nix |   3 +-
 pkgs/development/compilers/microhs/cpphs.nix  |   1 +
 .../microhs/patches/hugs-viewpatterns.patch   | 283 ++++++---
 .../compilers/microhs/patches/hugs.patch      | 545 +++++++-----------
 .../compilers/microhs/patches/link-math.patch |  21 -
 .../microhs/patches/simple-unicode.patch      |  35 --
 pkgs/development/compilers/microhs/stage1.nix |   9 +-
 pkgs/development/compilers/microhs/stage2.nix |   3 +-
 pkgs/top-level/haskell-packages.nix           |  14 +-
 11 files changed, 426 insertions(+), 496 deletions(-)
 delete mode 100644 pkgs/development/compilers/microhs/0.15.4.0.nix
 create mode 100644 pkgs/development/compilers/microhs/0.16.8.0.nix
 delete mode 100644 pkgs/development/compilers/microhs/patches/link-math.patch
 delete mode 100644 pkgs/development/compilers/microhs/patches/simple-unicode.patch

diff --git a/pkgs/development/compilers/microhs/0.15.4.0.nix b/pkgs/development/compilers/microhs/0.15.4.0.nix
deleted file mode 100644
index b0f454e723a0..000000000000
--- a/pkgs/development/compilers/microhs/0.15.4.0.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "0.15.4.0";
-  hash = "sha256-FUr2EA3zbmt2Tr2F8zT1wHnB8GDlUVb2W1fP4IqNd80=";
-}
diff --git a/pkgs/development/compilers/microhs/0.16.8.0.nix b/pkgs/development/compilers/microhs/0.16.8.0.nix
new file mode 100644
index 000000000000..2f94ae113da4
--- /dev/null
+++ b/pkgs/development/compilers/microhs/0.16.8.0.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "0.16.8.0";
+  hash = "sha256-oKaYEuRLQrhGx3I3o21OgTphJjtYWdIMvH45chvkeG8=";
+}
diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
index 6a9397208dfe..d8f6b9041df6 100644
--- a/pkgs/development/compilers/microhs/common.nix
+++ b/pkgs/development/compilers/microhs/common.nix
@@ -30,8 +30,7 @@ let
     patches = [
       ./patches/hugs.patch
       ./patches/hugs-viewpatterns.patch
-    ]
-    ++ lib.optional stdenv.hostPlatform.isGnu ./patches/link-math.patch;
+    ];
 
     # The source contains pre-compiled files
     # We delete them to be certain we are building from source
diff --git a/pkgs/development/compilers/microhs/cpphs.nix b/pkgs/development/compilers/microhs/cpphs.nix
index 7b288ebe4120..314c0a970796 100644
--- a/pkgs/development/compilers/microhs/cpphs.nix
+++ b/pkgs/development/compilers/microhs/cpphs.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (
 
       mkdir -p bin generated
       touch cpphssrc/malcolm-wallace-universe/.git targets.conf
+      cp ${microhs}/lib/mcabal/${microhs.haskellCompilerName}/packages/${microhs.haskellCompilerName}/data/mhs.conf mhs.conf
       cp ${microhs}/bin/mhs bin/mhs
     '';
 
diff --git a/pkgs/development/compilers/microhs/patches/hugs-viewpatterns.patch b/pkgs/development/compilers/microhs/patches/hugs-viewpatterns.patch
index 5fc8c08d2b72..1765eba15986 100644
--- a/pkgs/development/compilers/microhs/patches/hugs-viewpatterns.patch
+++ b/pkgs/development/compilers/microhs/patches/hugs-viewpatterns.patch
@@ -2,10 +2,10 @@ If you need to update this patch, apply it to the old version, then use Git to
 rebase it onto the new version.
 
 diff --git a/src/MicroHs/ExpPrint.hs b/src/MicroHs/ExpPrint.hs
-index 59afc0d0..bada27d2 100644
+index c4328370..565984cd 100644
 --- a/src/MicroHs/ExpPrint.hs
 +++ b/src/MicroHs/ExpPrint.hs
-@@ -30,7 +30,7 @@ removeUnused (ds, emain) = dfs roots M.empty
+@@ -31,7 +31,7 @@ removeUnused (ds, emain) = dfs roots M.empty
      dMap = M.fromList ds
      dfs :: [Ident] -> M.Map Exp -> [LDef]
      dfs [] done = M.toList done
@@ -14,20 +14,20 @@ index 59afc0d0..bada27d2 100644
                      | otherwise = dfs (freeVars e ++ is) (M.insert i e done)
                                    where e = fromMaybe (error $ "removeUnused: undef " ++ show i) $ M.lookup i dMap
  
-@@ -81,7 +81,7 @@ toStringCMdl :: CMdl -> String
+@@ -86,7 +86,7 @@ toStringCMdl :: CMdl -> String
  toStringCMdl (ds, emain) =
    let
      def :: (Ident, Exp) -> (String -> String) -> (String -> String)
--    def (i, e) r | Just (e', _) <- getForExp e = def (i, e') r
-+    def (i, e) r | isJust (getForExp e) = let Just (e', _) = getForExp e in def (i, e') r
+-    def (i, e) r | Just (_, e', _) <- getForExp e = def (i, e') r
++    def (i, e) r | isJust (getForExp e) = let Just(_, e', _) = getForExp e in def (i, e') r
      def (i, e) r =
        ("A " ++) . toStringP e . ((":" ++ showIdent i ++  " @\n") ++) . r . ("@" ++)
  
 diff --git a/src/MicroHs/Expr.hs b/src/MicroHs/Expr.hs
-index bd05f1bc..14225927 100644
+index e12cfd4c..d113864a 100644
 --- a/src/MicroHs/Expr.hs
 +++ b/src/MicroHs/Expr.hs
-@@ -514,7 +514,7 @@ getTupleConstr i =
+@@ -533,7 +533,7 @@ getTupleConstr i =
  getExprTuple :: EType -> Maybe [EType]
  getExprTuple = loop []
    where loop ts (EApp f a) = loop (a:ts) f
@@ -36,28 +36,24 @@ index bd05f1bc..14225927 100644
          loop _ _ = Nothing
  
  -- Create a tuple selector, component i (0 based) of n
-@@ -1015,13 +1015,13 @@ ppExprR raw = ppE
-     ppApp :: [Expr] -> Expr -> Doc
-     ppApp as (EApp f a) = ppApp (a:as) f
-     ppApp as f | raw = ppApply f as
--    ppApp as (EVar i) | isOperChar cop, [a, b] <- as = parens $ ppE a <+> text op <+> ppExpr b
--                      | isOperChar cop, [a] <- as    = parens $ ppE a <+> text op
--                      | cop == ',' && length op + 1 == length as
--                                                     = ppE (ETuple as)
--                      | op == "[]", length as == 1   = ppE (EListish (LList as))
--                        where op = unIdent (unQualIdent i)
--                              cop = head op
-+    ppApp as (EVar i) = case as of
-+      [a, b] | isOperChar cop -> parens $ ppE a <+> text op <+> ppExpr b
-+      [a] | isOperChar cop -> parens $ ppE a <+> text op
-+      _ | cop == ',' && length op + 1 == length as -> ppE (ETuple as)
-+        | op == "[]" && length as == 1 -> ppE (EListish (LList as))
-+      where op = unIdent (unQualIdent i)
-+            cop = head op
-     ppApp as f = ppApply f as
-     ppApply f as = parens $ hsep (map ppE (f:as))
- 
-@@ -1212,5 +1212,5 @@ getImplies _ = Nothing
+@@ -1039,11 +1039,11 @@ instance Pretty Expr where
+     ppApp :: PrettyPrec -> [Expr] -> Expr -> Doc
+     ppApp prec as (EApp f a) = ppApp prec (a:as) f
+     ppApp prec as f | raw = ppApply prec f as
+-    ppApp prec as (EVar i) | isOperChar cop, [a, b] <- as = maybeParens (prec > p) $ ppE pl a <+> text op <+> ppE pr b
+-                           | isOperChar cop, [a] <- as    = parens $ ppE appPrec a <+> text op
+-                           | cop == ',' && length op + 1 == length as
+-                                                          = ppE prec (ETuple as)
+-                           | op == "[]", length as == 1   = ppE prec (EListish (LList as))
++    ppApp prec as (EVar i) = case as of
++      [a, b] | isOperChar cop -> maybeParens (prec > p) $ ppE pl a <+> text op <+> ppE pr b
++      [a] | isOperChar cop -> parens $ ppE appPrec a <+> text op
++      _ | cop == ',' && length op + 1 == length as -> ppE prec (ETuple as)
++        | op == "[]" && length as == 1 -> ppE prec (EListish (LList as))
+       where op = unIdent (unQualIdent i)
+             cop = head op
+             (pl, p, pr) = lookupPrec op
+@@ -1255,5 +1255,5 @@ getImplies _ = Nothing
  
  dropForallContext :: EType -> EType
  dropForallContext (EForall _ _ t) = dropForallContext t
@@ -65,18 +61,18 @@ index bd05f1bc..14225927 100644
 +dropForallContext t | isJust (getImplies t) = let Just (_, t') = getImplies t in dropForallContext t'
                      | otherwise = t
 diff --git a/src/MicroHs/FFI.hs b/src/MicroHs/FFI.hs
-index 4e79ab18..292a28fb 100644
+index cc71597e..3c7de5af 100644
 --- a/src/MicroHs/FFI.hs
 +++ b/src/MicroHs/FFI.hs
-@@ -1,6 +1,7 @@
- module MicroHs.FFI(makeFFI) where
+@@ -2,6 +2,7 @@ module MicroHs.FFI(makeFFI) where
  import qualified Prelude(); import MHSPrelude
+ import Data.Char
  import Data.List
 +import Data.Maybe(fromJust, isJust)
  import MicroHs.Desugar(LDef)
  import MicroHs.Exp
  import MicroHs.Expr
-@@ -175,7 +176,8 @@ arity = length . fst . getArrows
+@@ -198,7 +199,8 @@ arity = length . fst . getArrows
  cTypeHsName :: HasCallStack => EType -> String
  cTypeHsName (EApp (EVar ptr) _t) | ptr == identPtr = "Ptr"
                                   | ptr == identFunPtr = "FunPtr"
@@ -86,7 +82,7 @@ index 4e79ab18..292a28fb 100644
  cTypeHsName t = errorMessage (getSLoc t) $ "Not a valid C type: " ++ showEType t
  
  cHsTypes :: [(String, String)]
-@@ -193,7 +195,8 @@ cHsTypes =
+@@ -225,7 +227,8 @@ expTypeHsName _ t = cTypeHsName t
  -- Use to construct 'foreign export ccall' signature.
  cTypeName :: EType -> String
  cTypeName (EApp (EVar ptr) _t) | ptr == identPtr = "void*"
@@ -96,7 +92,7 @@ index 4e79ab18..292a28fb 100644
  cTypeName t = errorMessage (getSLoc t) $ "Not a valid C type: " ++ showEType t
  
  cTypes :: [(String, String)]
-@@ -211,7 +214,8 @@ cTypes =
+@@ -243,7 +246,8 @@ cTypes =
  -- Use to construct 'foreign import javascript' return value wrapper.
  jsTypeNameR :: EType -> String
  jsTypeNameR (EApp (EVar ptr) _) | ptr == identPtr = "PTR"
@@ -106,7 +102,7 @@ index 4e79ab18..292a28fb 100644
  jsTypeNameR t = errorMessage (getSLoc t) $ "Not a valid Javascript return type: " ++ showEType t
  
  jsTypesR :: [(String, String)]
-@@ -224,7 +228,8 @@ jsTypesR =
+@@ -256,7 +260,8 @@ jsTypesR =
  -- Use to construct 'foreign import javascript' argument wrapper.
  jsTypeName :: EType -> String
  jsTypeName (EApp (EVar ptr) _) | ptr == identPtr = "Ptr"
@@ -116,46 +112,91 @@ index 4e79ab18..292a28fb 100644
  jsTypeName t = errorMessage (getSLoc t) $ "Not a valid Javascript argument type: " ++ showEType t
  
  jsTypes :: [(String, String)]
+diff --git a/src/MicroHs/Interactive.hs b/src/MicroHs/Interactive.hs
+index a1d69107..dc04d7a9 100644
+--- a/src/MicroHs/Interactive.hs
++++ b/src/MicroHs/Interactive.hs
+@@ -278,9 +278,9 @@ setOptions "+color" = do
+   modify $ \ is -> is{ isColor = True }
+ setOptions "-color" = do
+   modify $ \ is -> is{ isColor = False }
+-setOptions s | Just p <- stripPrefix "path=" s =
++setOptions ('p':'a':'t':'h':'=':p) =
+   modify $ \ is -> is{ isFlags = (isFlags is){ srcPaths = splitColonPath p } }
+-setOptions s | Just p <- stripPrefix "prompt=" s =
++setOptions ('p':'r':'o':'m':'p':'t':'=':p) =
+   modify $ \ is -> is{ isPrompt = p }
+ setOptions _ =
+   putStrLnI "Unknown flag.  Known flags: +s, -s, +c, -c, path=PATH, prompt=STR"
+@@ -348,9 +348,10 @@ err e = do
+ parseError :: String -> Maybe (FilePath, Int)
+ parseError s =
+   case words s of
+-    "error:" : ('"' : sfile) : "line" : sline : _ |
+-      Just file <- stripSuffix "\":" sfile,
+-      Just line <- stripSuffix "," sline >>= readMaybe -> Just (file, line)
++    "error:" : ('"' : sfile) : "line" : sline : _ -> do
++      file <- stripSuffix "\":" sfile
++      line <- stripSuffix "," sline >>= readMaybe
++      Just (file, line)
+     _ -> Nothing
+ 
+ err' :: String -> I ()
+@@ -556,9 +557,11 @@ finds str = do
+   let i = mkIdent str
+   case stLookup "type" i vs `alt` stLookup "value" i ts of
+     Left s -> putStrLnI s
+-    Right (Entry (EVar qi) _) | let loc@(SLoc f l _) = slocIdent qi, not (isNoSLoc loc) -> do
+-      ed <- getEditor
+-      _ <- liftIO $ system $ printf ed l f
+-      reload
+-      return ()
++    Right (Entry (EVar qi) _) -> case slocIdent qi of
++      loc@(SLoc f l _) | not (isNoSLoc loc) -> do
++        ed <- getEditor
++        _ <- liftIO $ system $ printf ed l f
++        reload
++        return ()
++      _ -> putStrLnI "Unknown location"
+     _ -> putStrLnI "Unknown location"
 diff --git a/src/MicroHs/Lex.hs b/src/MicroHs/Lex.hs
-index 12e0213f..ebe591df 100644
+index 49d70579..1580c3e9 100644
 --- a/src/MicroHs/Lex.hs
 +++ b/src/MicroHs/Lex.hs
-@@ -8,7 +8,7 @@ module MicroHs.Lex(
+@@ -9,7 +9,7 @@ module MicroHs.Lex(
  import qualified Prelude(); import MHSPrelude hiding(lex)
  import Data.Char
  import Data.List
--import Data.Maybe (fromJust)
-+import Data.Maybe (fromJust, isJust)
+-import Data.Maybe (fromJust, fromMaybe)
++import Data.Maybe (fromJust, fromMaybe, isJust)
  import MicroHs.Ident
  import Text.ParserComb(TokenMachine(..))
- 
-@@ -101,14 +101,14 @@ lex loc ('(':dcs@(d:cs)) | d == '#'  = TSpec loc 'L' : lex (addCol loc 2) cs
-                          | otherwise = TSpec loc '(' : lex (addCol loc 1) dcs
- lex loc ('#':')':cs) = TSpec loc 'R' : lex (addCol loc 2) cs
+ import Text.PrettyPrint.HughesPJLiteClass(prettyShow)
+@@ -144,10 +144,10 @@ lex loc ('(':dcs@(d:cs))
+                 par (TSpec _ ')') = p-1
+                 par _             = p
  -- Recognize #line 123 "file/name.hs"
 -lex loc ('#':xcs) | (SLoc _ _ 1) <- loc, Just cs <- stripPrefix "line " xcs =
-+lex (SLoc _ _ 1) ('#':'l':'i':'n':'e':' ':cs) =
++lex loc@(SLoc _ _ 1) ('#':'l':'i':'n':'e':' ':cs) =
    case span (/= '\n') cs of
-     (line, rs) ->        -- rs will contain the '\n', so subtract 1 below
-       let ws = words line
-           file = tail $ init $ ws!!1   -- strip the initial and final '"'
-           loc' = SLoc file (readInt (ws!!0) - 1) 1
-       in  lex loc' rs
+     (line, rs) -> lex (fromMaybe loc (lineDirective loc line)) rs
 -                  | (SLoc _ 1 1) <- loc, take 1 xcs == "!" =
 +lex loc@(SLoc _ 1 1) ('#':xcs@('!':cs)) =
    -- It's a shebang (#!), ignore the rest of the line
    skipLine loc xcs
  lex loc ('!':' ':cs) =  -- ! followed by a space is always an operator
-@@ -231,7 +231,7 @@ tIndent ts = TIndent (tokensLoc ts) : ts
- 
- lexLitStr :: SLoc -> SLoc -> (String -> Token) -> (String -> Maybe Int) -> (String -> String) -> String -> [Token]
- lexLitStr oloc loc mk end post acs = loop loc [] acs
--  where loop l rs cs | Just k <- end cs   = mk (decodeEscs $ post $ reverse rs) : lex (addCol l k) (drop k cs)
-+  where loop l rs cs | isJust (end cs)    = let Just k = end cs in mk (decodeEscs $ post $ reverse rs) : lex (addCol l k) (drop k cs)
-         loop l rs ('\\':c:cs) | isSpace c = remGap l rs cs
-         loop l rs ('\\':'^':'\\':cs)      = loop (addCol l 3) ('\\':'^':'\\':rs) cs  -- special hack for unescaped \
-         loop l rs ('\\':cs)               = loop' (addCol l 1) ('\\':rs) cs
-@@ -270,8 +270,10 @@ decodeEsc ('x':cs) = conv 16 0 cs
+@@ -278,8 +278,8 @@ lexLitStr :: SLoc -> SLoc -> ([[Token]] -> String -> [Token]) -> (String -> Mayb
+ lexLitStr oloc loc mk end post interp acs = loop loc [] [] acs
+   where
+         loop :: SLoc -> String -> [[Token]] -> String -> [Token]
+-        loop l rs tss cs | Just k <- end cs   = mk (reverse tss) (decodeEscs $ post $ reverse rs) ++ lex (addCol l k) (drop k cs)
+-                         | Just (ts, cs', l') <- interp l cs = loop l' (chMark : rs) (ts : tss) cs'
++        loop l rs tss cs | isJust (end cs)    = let Just k = end cs in mk (reverse tss) (decodeEscs $ post $ reverse rs) ++ lex (addCol l k) (drop k cs)
++                         | isJust (interp l cs) = let Just (ts, cs', l') = interp l cs in loop l' (chMark : rs) (ts : tss) cs'
+         loop l rs tss ('\\':c:cs) | isSpace c = remGap l rs tss cs
+         loop l rs tss ('\\':'^':'\\':cs)      = loop (addCol l 3) ('\\':'^':'\\':rs) tss cs  -- special hack for unescaped \
+         loop l rs tss ('\\':cs)               = loop' (addCol l 1) ('\\':rs) tss cs
+@@ -322,8 +322,10 @@ decodeEsc ('x':cs) = conv 16 0 cs
  decodeEsc ('o':cs) = conv 8 0 cs
  decodeEsc ('^':c:cs) | '@' <= c && c <= '_' = chr (ord c - ord '@') : decodeEscs cs
  decodeEsc cs@(c:_) | isDigit c = conv 10 0 cs
@@ -168,20 +209,50 @@ index 12e0213f..ebe591df 100644
  decodeEsc (c  :cs) = c : decodeEscs cs
  decodeEsc []       = mhsError "Bad \\ escape"
  
-@@ -417,7 +419,7 @@ pragma loc cs =
-   in  case words cs of
-         p : _ | map toUpper p == "SOURCE" -> TPragma loc p : skip
+@@ -479,7 +481,7 @@ pragma loc cs =
+   in  case map toUpper p of
+         "SOURCE" -> TPragma loc p : skip
          -- hsc2hs generates LINE pragmas
--        p : ln@(_:_) : fn : _ | map toUpper p == "LINE", all isDigit ln ->
-+        p : ln@(_:_) : fn : _ | map toUpper p == "LINE" && all isDigit ln ->
-           let f = tail (init fn)
-               l = readInt ln - 1
-           in  seq l $ skipNest (SLoc f l 1) 1 ('#':cs)
+-        "LINE" | Just loc' <- lineDirective loc rest -> skipNest loc' 1 ('#':cs)
++        "LINE" | isJust (lineDirective loc rest) -> let Just loc' = lineDirective loc rest in skipNest loc' 1 ('#':cs)
+         _ -> skip
+ 
+ -- Parse the arguments of a '#line 123 "file/name.hs"' directive or a LINE pragma.
+@@ -501,7 +503,9 @@ lineDirective (SLoc file _ _) cs =
+   where
+     quoted rs =
+       case break (== '"') rs of
+-        (_, '"':qs) | (_, '"':nm) <- break (== '"') (reverse qs) -> Just (reverse nm)
++        (_, '"':qs) -> case break (== '"') (reverse qs) of
++          (_, '"':nm) -> Just (reverse nm)
++          _ -> Nothing
+         _ -> Nothing
+ 
+ -- | This is the magical layout resolver, straight from the Haskell report.
 diff --git a/src/MicroHs/Main.hs b/src/MicroHs/Main.hs
-index 913c197b..7f17e313 100644
+index aff0f432..ada11aba 100644
 --- a/src/MicroHs/Main.hs
 +++ b/src/MicroHs/Main.hs
-@@ -141,16 +141,16 @@ decodeArgs f mdls (arg:args) =
+@@ -69,14 +69,14 @@ main = do
+       let flags' = flags { preload = preload' }
+       withArgs rargs $
+         case () of
+-          _ | Just p <- listPkg flags'        -> mainListPkg flags' p
+-          _ | Just p <- buildPkg flags'       -> mainBuildPkg flags' p mdls
+-          _ | Just s <- evalArg flags'        -> mainEvalArg flags' s mdls
++          _ | isJust (listPkg flags')         -> let Just p = listPkg flags' in mainListPkg flags' p
++          _ | isJust (buildPkg flags')        -> let Just p = buildPkg flags' in mainBuildPkg flags' p mdls
++          _ | isJust (evalArg flags')         -> let Just s = evalArg flags' in mainEvalArg flags' s mdls
+           _ | noCode flags'                   -> mainNoCode flags' mdls
+           _ | installPkg flags'               -> mainInstallPackage flags' mdls
+           _ | interactive flags'              -> mainInteractive flags' mdls
+           _ | null mdls                       -> mainCompileC flags' [] ""
+-          _ | [s] <- mdls                     -> mainCompile flags' (mkIdentSLoc (SLoc "command-line" 0 0) s)
++          _ | length mdls == 1                -> mainCompile flags' (mkIdentSLoc (SLoc "command-line" 0 0) $ head mdls)
+           _                                   -> mhsError usage
+ 
+ mHSPKG :: String
+@@ -161,25 +161,25 @@ decodeArgs f mdls (arg:args) =
      "-z"        -> decodeArgs f{compress = True} mdls args
      "-b64"      -> decodeArgs f{base64 = True} mdls args
      "-Q"        -> decodeArgs f{installPkg = True} mdls args
@@ -195,6 +266,8 @@ index 913c197b..7f17e313 100644
 -                -> decodeArgs f{fArgs = fArgs f ++ [s]} mdls args'
 -    "-pgmF" | s : args' <- args
 -                -> decodeArgs f{fPgm = Just s} mdls args'
+-    "-interactive-print" | s : args' <- args
+-                -> decodeArgs f{iPrint = Just s} mdls args'
 +    "-o" | not (null args)
 +                -> let s : args' = args in decodeArgs f{output = s} mdls args'
 +    "-optc" | not (null args)
@@ -205,23 +278,36 @@ index 913c197b..7f17e313 100644
 +                -> let s : args' = args in decodeArgs f{fArgs = fArgs f ++ [s]} mdls args'
 +    "-pgmF" | not (null args)
 +                -> let s : args' = args in decodeArgs f{fPgm = Just s} mdls args'
++    "-interactive-print" | not (null args)
++                -> let s : args' = args in decodeArgs f{iPrint = Just s} mdls args'
      "-F"        -> decodeArgs f{doF = True} mdls args
-     '-':'i':[]  -> decodeArgs f{paths = []} mdls args
-     '-':'i':s   -> decodeArgs f{paths = paths f ++ [s]} mdls args
-@@ -163,7 +163,7 @@ decodeArgs f mdls (arg:args) =
-     '-':'a':s   -> decodeArgs f{pkgPath = pkgPath f ++ [s]} mdls args
-     '-':'L':s   -> decodeArgs f{listPkg = Just s} mdls args
+     "--stdin"   -> decodeArgs f{useStdin = True} mdls args
+     "--interactive"   -> decodeArgs f{interactive = True} mdls args
+-    "--embed-ffis" | s : args' <- args
+-                -> decodeArgs f{embedFFIs = embedFFIs f ++ splitColonPath s} mdls args'
+-    "--embed-packages" | s : args' <- args, let ps = splitColonPath s
+-                -> decodeArgs f{embedPkgs = embedPkgs f ++ ps, embedFFIs = embedFFIs f ++ ps} mdls args'
++    "--embed-ffis" | not (null args)
++                -> let s : args' = args in decodeArgs f{embedFFIs = embedFFIs f ++ splitColonPath s} mdls args'
++    "--embed-packages" | not (null args)
++                -> let s : args' = args; ps = splitColonPath s in decodeArgs f{embedPkgs = embedPkgs f ++ ps, embedFFIs = embedFFIs f ++ ps} mdls args'
+     "-fno-code" -> decodeArgs f{noCode = True} mdls args
+     '-':'i':[]  -> decodeArgs f{srcPaths = []} mdls args
+     '-':'i':s   -> decodeArgs f{srcPaths = srcPaths f ++ splitColonPath s} mdls args
+@@ -194,7 +194,7 @@ decodeArgs f mdls (arg:args) =
      '-':'p':s   -> decodeArgs f{preload = preload f ++ [s]} mdls args
--    '-':'d':'d':'u':'m':'p':'-':r | Just d <- lookup r dumpFlagTable ->
+     '-':'E':s   -> decodeArgs f{editor = Just s} mdls args
+     '-':'e':s   -> decodeArgs f{evalArg = Just s} mdls args
+-    _ | Just r  <- stripPrefix "-ddump-" arg, Just d <- lookup r dumpFlagTable ->
 +    '-':'d':'d':'u':'m':'p':'-':r | isJust (lookup r dumpFlagTable) -> let Just d = lookup r dumpFlagTable in
                     decodeArgs f{dumpFlags = d : dumpFlags f} mdls args
-     "--stdin"   -> decodeArgs f{useStdin = True} mdls args
+ 
      '-':_       -> mhsError $ "Unknown flag: " ++ arg ++ "\n" ++ usage
 diff --git a/src/MicroHs/TypeCheck.hs b/src/MicroHs/TypeCheck.hs
-index db7f3527..b006e8f9 100644
+index 62ddda14..df002e5d 100644
 --- a/src/MicroHs/TypeCheck.hs
 +++ b/src/MicroHs/TypeCheck.hs
-@@ -824,7 +824,7 @@ tInst :: HasCallStack => Expr -> EType -> T (Expr, EType)
+@@ -834,7 +834,7 @@ tInst :: HasCallStack => Expr -> EType -> T (Expr, EType)
  tInst ae (EForall _ vks t) = do
    t' <- tInstForall vks t
    tInst ae t'
@@ -230,7 +316,7 @@ index db7f3527..b006e8f9 100644
    --tcTrace $ "tInst: addConstraint: " ++ show ae ++ ", " ++ show d ++ " :: " ++ show ctx
  {-
    if eqExpr ae eCannotHappen then
-@@ -1326,7 +1326,7 @@ expandClass d = return [d]
+@@ -1342,7 +1342,7 @@ expandClass d = return [d]
  -- Ignoring initial quantifiers and context, how many arrows does the type have?
  countArrows :: EType -> Int
  countArrows (EForall _ _ t) = countArrows t
@@ -239,7 +325,7 @@ index db7f3527..b006e8f9 100644
                | otherwise = length . fst . getArrows $ t
  
  simpleEqn :: Expr -> [Eqn]
-@@ -1772,7 +1772,7 @@ tInferExpr = tInfer tcExpr
+@@ -1819,7 +1819,7 @@ tInferExpr = tInfer tcExpr
  
  tCheckExpr :: HasCallStack =>
                EType -> Expr -> T Expr
@@ -248,7 +334,7 @@ index db7f3527..b006e8f9 100644
  --  tcTrace $ "tCheckExpr: " ++ show (e, ctx, t')
    xt <- expandSyn t
    unless (eqEType t xt) undefined
-@@ -2125,7 +2125,7 @@ needDsCase ex lbls ae =
+@@ -2177,7 +2177,7 @@ needDsCase ex lbls ae =
        vt <- gets valueTable
        case stLookupGlbUnqMany lbl vt of
          -- check the return type of an unambiguous label
@@ -257,7 +343,7 @@ index db7f3527..b006e8f9 100644
          _ -> return Nothing
  
  -- Do a record update using case.
-@@ -2184,8 +2184,8 @@ tcExprAp mt ae args = do
+@@ -2236,8 +2236,8 @@ tcExprAp mt ae args = do
                   EUVar r -> fmap (fromMaybe t) (getUVar r)
                   _ -> return t
  --             tcTrace $ "exExprAp: EVar " ++ showIdent i ++ " :: " ++ showExpr t ++ " = " ++ showExpr t' ++ " mt=" ++ show mt
@@ -268,7 +354,7 @@ index db7f3527..b006e8f9 100644
                 _ -> tcExprApFn mt fn t' args
      EQVar f t ->  -- already resolved
        tcExprApFn mt f t args
-@@ -2216,17 +2216,17 @@ tcExprApFn mt fn atfn aargs = do
+@@ -2268,17 +2268,17 @@ tcExprApFn mt fn atfn aargs = do
    let -- loop _ats aas ft | trace ("loop: " ++ show (aas, ft)) False = undefined
        loop ats [] ft = final (reverse ats) ft
        loop ats aas@(a:as) aft = do
@@ -292,7 +378,16 @@ index db7f3527..b006e8f9 100644
              (at, rt) <- unArrow loc aft'
              --traceM ("ARet " ++ show (at, rt))
              loop (ArgExpr a at : ats) as rt
-@@ -2543,7 +2543,7 @@ nextArg :: EType -> Arg
+@@ -2521,7 +2521,7 @@ tcOper ae aies = do
+   fixs <- gets fixTable
+   let
+     opfix :: (Ident, Expr) -> T ((Expr, Fixity), Expr)
+-    opfix (i, e) | Just 2 <- getTupleConstr i =  -- tcLSect/tcRSect can introduce ',' as an operator
++    opfix (i, e) | Just 2 == getTupleConstr i =  -- tcLSect/tcRSect can introduce ',' as an operator
+       return ((EVar i, (AssocNone, -1)), e)
+     opfix (i, e) = do
+       (ei, _) <- tLookupV i
+@@ -2602,7 +2602,7 @@ nextArg :: EType -> Arg
  nextArg (EForall _ []  t)                  = nextArg t
  nextArg (EForall QReqd (ik:iks) t)         = AReqd ik (EForall QReqd iks t)
  nextArg (EForall q     iks      t)         = AForall q iks t
@@ -301,7 +396,7 @@ index db7f3527..b006e8f9 100644
            | otherwise                      = ARet t
  
  tcExprLam :: HasCallStack => Expected -> SLoc -> [Eqn] -> T Expr
-@@ -2559,7 +2559,7 @@ tcEqns' top at eqns =
+@@ -2618,7 +2618,7 @@ tcEqns' top at eqns =
    case at of
      EForall QExpl iks t -> withExtTyps iks $ tcEqns' top t eqns
      EForall QImpl   _ t ->                   tcEqns' top t eqns
@@ -310,7 +405,7 @@ index db7f3527..b006e8f9 100644
        let loc = getSLoc eqns
        d <- newADictIdent loc
        f <- newIdent loc "fcnD"
-@@ -3109,7 +3109,7 @@ skolemise (EForall _ tvs ty) = do -- Rule PRPOLY
+@@ -3173,7 +3173,7 @@ skolemise (EForall _ tvs ty) = do -- Rule PRPOLY
    (sks1, ty') <- shallowSkolemise tvs ty
    (sks2, ty'') <- skolemise ty'
    return (sks1 ++ sks2, ty'')
@@ -319,7 +414,7 @@ index db7f3527..b006e8f9 100644
    (sks, res_ty') <- skolemise res_ty
    return (sks, arg_ty `tArrow` res_ty')
  skolemise (EApp f a) = do
-@@ -3178,13 +3178,13 @@ subsCheckRho loc exp1 (EForall _ vs1 t1) (EForall _ vs2 t2) | length vs1 == leng
+@@ -3242,13 +3242,13 @@ subsCheckRho loc exp1 (EForall _ vs1 t1) (EForall _ vs2 t2) | length vs1 == leng
  subsCheckRho loc exp1 sigma1@EForall{} rho2 = do -- Rule SPEC
    (exp1', rho1) <- tInst exp1 sigma1
    subsCheckRho loc exp1' rho1 rho2
@@ -336,7 +431,7 @@ index db7f3527..b006e8f9 100644
    (a2,r2) <- unArrow loc rho2
    subsCheckFun loc exp1 a1 r1 a2 r2
  subsCheckRho loc exp1 tau1 tau2 = do  -- Rule MONO
-@@ -3366,10 +3366,12 @@ canonPatSynType at = do
+@@ -3430,10 +3430,12 @@ canonPatSynType at = do
        pure $ mkTyp [] emptyCtx [] emptyCtx ty
  
  splitPatSynType :: EType -> ([IdKind], EConstraint, [IdKind], EConstraint, EType)
@@ -350,10 +445,10 @@ index db7f3527..b006e8f9 100644
 +      (ctx1, EForall _ vks2 t1) <- getImplies t0
 +      (ctx2, ty) <- getImplies t1
 +      Just (vks1, ctx1, vks2, ctx2, ty)
- splitPatSynType t = impossibleShow t
+ splitPatSynType t = impossiblePP t
  
  -----
-@@ -3465,7 +3467,7 @@ defaultOneTyVar tv = do
+@@ -3529,7 +3531,7 @@ defaultOneTyVar tv = do
  --  traceM $ "defaultOneTyVar: cvs = " ++ show cvs
    dvs <- getSuperClasses cvs                            -- add superclasses
  --  traceM $ "defaultOneTyVar: dvs = " ++ show dvs
@@ -362,7 +457,7 @@ index db7f3527..b006e8f9 100644
          take 1 $ filter (\ t -> all (\ cc -> soluble cc t) cvs) ts
                 | otherwise = []
        soluble c t = fst $ flip tcRun old $ do
-@@ -3571,7 +3573,7 @@ solvers =
+@@ -3634,7 +3636,7 @@ solvers =
  -- Examine each goal, either solve it (possibly producing new goals) or let it remain unsolved.
  solveMany :: [Goal] -> [UGoal] -> [(EType, Soln)] -> [Improve] -> T ([UGoal], [Soln], [Improve])
  solveMany [] uns sol imp = return (uns, map snd sol, imp)
@@ -371,7 +466,7 @@ index db7f3527..b006e8f9 100644
    solveMany cnss uns ((ct, (di, EVar dd)) : sol) imp
  -- Need to handle ct of the form C => T, and forall a . T
  solveMany (cns@(di, ct) : cnss) uns sol imp = do
-@@ -3889,7 +3891,7 @@ solveEq eqs t1 t2 | normTypeEq eqs t1 `eqEType` normTypeEq eqs t2 = Just []
+@@ -3970,7 +3972,7 @@ solveEq eqs t1 t2 | normTypeEq eqs t1 `eqEType` normTypeEq eqs t2 = Just []
  -- XXX This guaranteed by how it's called, but I'm not sure it always works properly.
  addTypeEq :: EType -> EType -> TypeEqTable -> TypeEqTable
  addTypeEq t1 t2 aeqs =
@@ -380,7 +475,7 @@ index db7f3527..b006e8f9 100644
        deref (ESign t _) = t
        deref t = t
        t1' = deref t1
-@@ -3990,7 +3992,7 @@ standaloneDeriving str narg act = do
+@@ -4071,7 +4073,7 @@ standaloneDeriving str narg act = do
  --  traceM ("standaloneDeriving 1 " ++ show (_vks, _ctx, cc))
    (cls, ts, tname) <-
      case getAppM cc of
diff --git a/pkgs/development/compilers/microhs/patches/hugs.patch b/pkgs/development/compilers/microhs/patches/hugs.patch
index 2948380da664..698d159824a4 100644
--- a/pkgs/development/compilers/microhs/patches/hugs.patch
+++ b/pkgs/development/compilers/microhs/patches/hugs.patch
@@ -1,365 +1,260 @@
-This patch is based on https://github.com/augustss/MicroHs/pull/429
-If you need to update it, rebase the above PR onto the new version's tag.
-
-diff --git a/hugs/Data/Semigroup.hs b/hugs/Data/Semigroup.hs
-index b7360013..eab8c48d 100644
---- a/hugs/Data/Semigroup.hs
-+++ b/hugs/Data/Semigroup.hs
-@@ -18,11 +18,11 @@ class Semigroup a where
-     | otherwise = f x0 y0
-     where
-       f x y
--        | even y == 0 = f (x <> x) (y `quot` 2)
-+        | even y = f (x <> x) (y `quot` 2)
-         | y == 1 = x
-         | otherwise = g (x <> x) (y `quot` 2) x
-       g x y z
--        | even y == 0 = g (x <> x) (y `quot` 2) z
-+        | even y = g (x <> x) (y `quot` 2) z
-         | y == 1 = x <> z
-         | otherwise = g (x <> x) (y `quot` 2) (x <> z)
+diff --git a/ghc/MHSPrelude.hs b/ghc/MHSPrelude.hs
+index 33d891af..3f967683 100644
+--- a/ghc/MHSPrelude.hs
++++ b/ghc/MHSPrelude.hs
+@@ -1,6 +1,6 @@
+ {-# OPTIONS_GHC -Wno-orphans #-}
+ {-# LANGUAGE CPP #-}
+-module MHSPrelude(module Prelude, module Control.DeepSeq, module Control.Arrow, module MHSPrelude, Type, Int64, HasCallStack) where
++module MHSPrelude(module Prelude, module Control.DeepSeq, module Control.Arrow, module Text.Read, module MHSPrelude, Type, Int64, HasCallStack) where
+ import Prelude
+ import Control.Arrow(first, second)
+ import Control.DeepSeq
+@@ -13,6 +13,7 @@ import GHC.Stack
+ import Data.Kind
+ import System.Environment
+ import System.IO
++import Text.Read(readMaybe)
  
-diff --git a/hugs/Data/String.hs b/hugs/Data/String.hs
-new file mode 100644
-index 00000000..1de782d3
---- /dev/null
-+++ b/hugs/Data/String.hs
-@@ -0,0 +1,17 @@
-+module Data.String(
-+  IsString(..),
-+  String,
-+  lines, unlines,
-+  words, unwords,
-+  ) where
-+
-+import qualified Data.ByteString.Char8 as BS8
-+
-+class IsString a where
-+  fromString :: String -> a
-+
-+instance IsString [Char] where
-+  fromString s = s
-+
-+instance IsString BS8.ByteString where
-+  fromString = BS8.pack
-diff --git a/hugs/Data/Text.hs b/hugs/Data/Text.hs
-index fbd1c731..75f8e829 100644
---- a/hugs/Data/Text.hs
-+++ b/hugs/Data/Text.hs
-@@ -8,6 +8,7 @@ module Data.Text(
-   null,
-   head,
-   tail,
-+  cons,
-   uncons,
-   ) where
- import Prelude hiding(head, tail, null)
-@@ -64,6 +65,9 @@ head (T t) = Prelude.head t
- tail :: Text -> Text
- tail (T t) = T (Prelude.tail t)
+ #include "MachDeps.h"
  
-+cons :: Char -> Text -> Text
-+cons c (T t) = T (c : t)
-+
- uncons :: Text -> Maybe (Char, Text)
- uncons t | null t    = Nothing
-          | otherwise = Just (head t, tail t)
 diff --git a/hugs/MHSPrelude.hs b/hugs/MHSPrelude.hs
-index cb6b36f6..cb47e041 100644
+index 09300495..8d6778b4 100644
 --- a/hugs/MHSPrelude.hs
 +++ b/hugs/MHSPrelude.hs
-@@ -4,10 +4,11 @@ module MHSPrelude(
-   module Prelude,
-   module MHSPrelude,
- --  module Control.Monad.Fail,
--  module Control.Arrow,
-+  -- Exporting these with 'module Control.Arrow' does not work
-+  first, second,
+@@ -8,15 +8,18 @@ module MHSPrelude(
+   first, second,
    module Data.Monoid,
    module Data.Semigroup,
--  (<$>), Applicative(..), (*>),
-+  (<$>), Applicative(..), (*>), (<*), (>=>), (<=<)
+-  (<$>), Applicative(..), (*>), (<*), (>=>), (<=<)
++  (<$>), Applicative(..), (*>), (<*), (>=>), (<=<),
++  getExecutablePath,
++  listDirectory
    ) where
  import Hugs.Prelude()
- import Prelude hiding(fail)
-@@ -16,6 +17,7 @@ import Control.Arrow(first, second)
+-import Prelude hiding(fail)
++import Prelude hiding(catch, fail)
+ import qualified Prelude
+ import Control.Arrow(first, second)
  import Control.Applicative
  import Control.Exception(Exception, try)
  --import Control.Monad.Fail
-+import Data.Int
++import Data.ByteString(ByteString)
+ import Data.Int
  import Data.List
  import Data.Maybe
- import Data.Monoid
-@@ -55,6 +57,12 @@ spanEnd p xs = (dropWhileEnd p xs, takeWhileEnd p xs)
- breakEnd :: (a -> Bool) -> [a] -> ([a], [a])
- breakEnd p = spanEnd (not . p)
+@@ -27,9 +30,11 @@ import Data.Text(Text, append, pack)
+ import Data.Word
+ import Data.Version
+ import Debug.Trace
++import System.Directory (getDirectoryContents)
+ import System.IO
+ import System.Environment
+ import System.IO.MD5
++import Text.Read (reads)
  
-+subsequences :: [a] -> [[a]]
-+subsequences xs = [] : sub xs
-+  where sub []     = []
-+        sub (x:xs) = [x] : foldr f [] (sub xs)
-+          where f ys r = ys : (x : ys) : r
-+
- ------- Version --------
+ ------- List --------
  
- makeVersion :: [Int] -> Version
-@@ -193,6 +201,7 @@ force :: (NFData a) => a -> a
- force x = x `deepseq` x
+@@ -126,7 +131,7 @@ openFileM path m = do
  
- instance NFData Int
-+instance NFData Int64
- instance NFData Word
- instance NFData Float
- instance NFData Double
-@@ -229,3 +238,11 @@ instance NFData MD5CheckSum
+ openBinaryFileM :: FilePath -> IOMode -> IO (Maybe Handle)
+ openBinaryFileM path m = do
+-  r <- (try $ openBinaryFile path m) :: IO (Either IOError Handle)
++  r <- try $ openBinaryFile path m
+   case r of
+     Left _ -> return Nothing
+     Right h -> return (Just h)
+@@ -167,6 +172,11 @@ openTmpFile tmplt = do
  
- class HasCallStack
- instance HasCallStack
-+
-+(<=<) :: forall m a b c . Monad m => (b -> m c) -> (a -> m b) -> (a -> m c)
-+f <=< g = \ a -> do
-+  b <- g a
-+  f b
+ ------- Read --------
+ 
++readMaybe :: Read a => String -> Maybe a
++readMaybe s = case reads s of
++    [(r, _)] -> Just r
++    _ -> Nothing
 +
-+(>=>) :: forall m a b c . Monad m => (a -> m b) -> (b -> m c) -> (a -> m c)
-+(>=>) = flip (<=<)
-diff --git a/src/MicroHs/Compile.hs b/src/MicroHs/Compile.hs
-index ddec7993..643319aa 100644
---- a/src/MicroHs/Compile.hs
-+++ b/src/MicroHs/Compile.hs
-@@ -123,12 +123,17 @@ compile flags nm ach = do
-   return ((tModuleName cm, concatMap tBindingsOf $ cachedModules ch), syms, ch)
+ mhsError :: String -> a
+ mhsError = error
  
- -- Compile a module for the interactive system
--compileInteractive :: Flags -> EModule -> CM (TModule [LDef], Symbols, TCState)
--compileInteractive flags mdl = do
--  ((dmdl, syms, _, _, _), tcstate) <- compileModuleP flags ImpNormal mdl
-+compileInteractive :: Flags -> EModule -> Maybe TCState -> CM (TModule [LDef], Symbols, TCState)
-+compileInteractive flags mdl mtcstate = do
-+  ((dmdl, syms, _, _, _), tcstate') <- compile
-+    flags ImpNormal mdl
-   loadBoots flags
-   loadDependencies flags
--  return (dmdl, syms, tcstate)
-+  return (dmdl, syms, tcstate')
-+  where
-+    compile = case mtcstate of
-+      Nothing -> compileModuleP
-+      Just tcstate -> compileModuleP' (\flags _ impt aimps mdl -> typeCheck' flags impt (map filterImports aimps) mdl tcstate)
+@@ -220,6 +230,7 @@ instance NFData Bool
+ instance NFData Ordering
+ instance NFData ()
+ instance NFData Text
++instance NFData ByteString
  
- -- Compile a module with the given name.
- -- If the module has already been compiled, return the cached result.
-@@ -233,7 +238,12 @@ compileModule flags impt mn pathfn file = do
-   return (cmdl, syms, tThis + tImp)
+ instance NFData Integer where
+   rnf x = (x == 0) `seq` ()
+@@ -256,3 +267,11 @@ f <=< g = \ a -> do
  
- compileModuleP :: Flags -> ImpType -> EModule -> CM ((TModule [LDef], Symbols, [(ImpType, IdentModule)], Time, Time), TCState)
--compileModuleP flags impt mdl@(EModule _ _ defs) = do
-+compileModuleP = compileModuleP' typeCheck
+ (>=>) :: forall m a b c . Monad m => (a -> m b) -> (b -> m c) -> (a -> m c)
+ (>=>) = flip (<=<)
 +
-+compileModuleP'
-+  :: (Flags -> GlobTables -> ImpType -> [(ImportSpec, TModule [LDef])] -> EModule -> (TModule [EDef], GlobTables, Symbols, TCState))
-+  -> Flags -> ImpType -> EModule -> CM ((TModule [LDef], Symbols, [(ImpType, IdentModule)], Time, Time), TCState)
-+compileModuleP' tc flags impt mdl@(EModule _ _ defs) = do
-   -- liftIO $ putStrLn $ showEModule mdl
-   -- liftIO $ putStrLn $ showEDefs defs
-   let
-@@ -244,7 +254,7 @@ compileModuleP flags impt mdl@(EModule _ _ defs) = do
-   t3 <- liftIO getTimeMilli
-   glob <- gets getCacheTables
-   let
--    (tmdl, glob', syms, tcstate) = typeCheck flags glob impt (zip specs impMdls) mdl
-+    (tmdl, glob', syms, tcstate) = tc flags glob impt (zip specs impMdls) mdl
-   modify $ setCacheTables glob'
-   dumpIf flags Dtypecheck $
-     liftIO $ putStrLn $ "type checked:\n" ++ showTModule showEDefs tmdl ++ "-----\n"
-@@ -258,9 +268,9 @@ compileModuleP flags impt mdl@(EModule _ _ defs) = do
-   return ((dmdl, syms, imported, tThis, tImp), tcstate)
++getExecutablePath :: forall a . IO a
++getExecutablePath = error "unimplemented"
++
++listDirectory :: FilePath -> IO [FilePath]
++listDirectory dir = do
++  r <- getDirectoryContents dir
++  return $ filter (\s -> s /= "." && s /= "..") r
+diff --git a/hugs/System/IO/Serialize.hs b/hugs/System/IO/Serialize.hs
+index 81bc636f..5ef4613f 100644
+--- a/hugs/System/IO/Serialize.hs
++++ b/hugs/System/IO/Serialize.hs
+@@ -8,7 +8,9 @@ module System.IO.Serialize(
+   writeSerialized,
+   writeSerializedCompressed,
+   readSerialized,
++  readSerializedBS,
+   ) where
++import Data.ByteString(ByteString)
+ --import System.IO
  
- compileToCombinators :: TModule [LDef] -> TModule [LDef]
--compileToCombinators dmdl = do
-+compileToCombinators dmdl =
-   let cmdl = setBindings dmdl [ (i, compileOpt e) | (i, e) <- tBindingsOf dmdl ]
--  seq (rnf cmdl) cmdl  -- This makes execution slower, but speeds up GC
-+  in seq (rnf cmdl) cmdl  -- This makes execution slower, but speeds up GC
+ {-
+@@ -29,5 +31,8 @@ writeSerialized = errhugs
+ readSerialized ::  FilePath -> IO a
+ readSerialized = errhugs
  
- -- Add implicit imports:
- --   import Prelude
++readSerializedBS :: forall a . ByteString -> IO a
++readSerializedBS = errhugs
++
+ errhugs :: a
+ errhugs = error "System.IO.Serialize: serialization not available with hugs"
+diff --git a/lib/Data/Char/Unicode.hs b/lib/Data/Char/Unicode.hs
+index 8932ab44..047fbde8 100644
+--- a/lib/Data/Char/Unicode.hs
++++ b/lib/Data/Char/Unicode.hs
+@@ -224,7 +224,32 @@ unicodeVersion :: Version
+ unicodeVersion = makeVersion [18,0,0]
+ compressedGCTable :: ByteString
+ compressedGCTable =
+-  "\159\25\22\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\160\25\22\17\131\19\21\17\20\21\4\15\18\26\21\20\21\18\10\10\20\1\17\17\20\10\4\16\130\10\17\150\0\18\134\0\151\1\18\135\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\130\1\0\0\1\0\1\0\0\1\130\0\1\1\131\0\1\0\0\1\130\0\130\1\0\0\1\0\0\1\0\1\0\1\0\0\1\0\1\1\0\1\0\0\1\130\0\1\0\1\0\0\1\1\4\0\130\1\131\4\0\2\1\0\2\1\0\2\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\2\1\0\1\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\134\1\0\0\1\0\0\1\1\0\1\131\0\1\0\1\0\1\0\1\0\196\1\4\4\153\1\145\3\131\20\139\3\141\20\132\3\134\20\3\20\3\144\20\239\5\0\1\0\1\3\20\0\1\29\29\3\130\1\17\0\131\29\20\20\0\17\130\0\29\0\29\0\0\1\144\0\29\136\0\162\1\0\1\1\130\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\132\1\0\1\18\0\1\0\0\1\1\178\0\175\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\21\132\5\7\7\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\29\165\0\29\3\3\133\17\168\1\17\12\3\3\21\21\19\29\172\5\12\5\17\5\5\17\5\5\17\130\5\133\29\154\4\131\29\131\4\17\17\138\29\133\26\130\18\17\17\19\17\17\21\21\138\5\17\26\130\17\159\4\3\137\4\148\5\137\8\131\17\4\4\5\226\4\17\4\134\5\26\21\133\5\3\3\5\5\21\131\5\4\4\137\8\130\4\21\21\4\141\17\29\26\4\5\157\4\154\5\29\29\216\4\138\5\4\141\29\137\8\160\4\136\5\3\3\21\130\17\3\29\29\5\19\19\149\4\131\5\3\136\5\3\130\5\3\132\5\29\29\142\17\29\152\4\130\5\29\29\17\29\138\4\132\29\151\4\20\134\4\26\26\132\29\136\5\168\4\3\151\5\26\159\5\6\181\4\5\6\5\4\130\6\135\5\131\6\5\6\6\4\134\5\137\4\5\5\17\17\137\8\17\3\142\4\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\130\29\131\4\29\29\5\4\130\6\131\5\29\29\6\6\29\29\6\6\5\4\135\29\6\131\29\4\4\29\130\4\5\5\29\29\137\8\4\4\19\19\133\10\21\19\4\17\5\29\29\5\5\6\29\133\4\131\29\4\4\29\29\149\4\29\134\4\29\4\4\29\4\4\29\4\4\29\29\5\29\130\6\5\5\131\29\5\5\29\29\130\5\130\29\5\134\29\131\4\29\4\134\29\137\8\5\5\130\4\5\17\137\29\5\5\6\29\136\4\29\130\4\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\130\6\132\5\29\5\5\6\29\6\6\5\29\29\4\142\29\4\4\5\5\29\29\137\8\17\19\134\29\4\133\5\29\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\6\5\6\131\5\29\29\6\6\29\29\6\6\5\132\29\131\5\6\131\29\4\4\29\130\4\5\5\29\29\137\8\21\4\133\10\137\29\5\4\29\133\4\130\29\130\4\29\131\4\130\29\4\4\29\4\29\4\4\130\29\4\4\130\29\130\4\130\29\139\4\131\29\6\6\5\6\6\130\29\130\6\29\130\6\5\29\29\4\133\29\6\141\29\137\8\130\10\133\21\19\21\132\29\5\130\6\5\135\4\29\130\4\29\150\4\29\143\4\29\29\5\4\130\5\131\6\29\130\5\29\131\5\134\29\5\5\29\130\4\29\4\4\29\29\4\4\5\5\29\29\137\8\134\29\17\134\10\21\4\5\6\6\17\135\4\29\130\4\29\150\4\29\137\4\29\132\4\29\29\5\4\6\5\132\6\29\5\6\6\29\6\6\5\5\134\29\6\6\132\29\130\4\29\4\4\5\5\29\29\137\8\29\4\4\6\139\29\5\5\6\6\136\4\29\130\4\29\168\4\5\5\4\130\6\131\5\29\130\6\29\130\6\5\4\21\131\29\130\4\6\134\10\130\4\5\5\29\29\137\8\136\10\21\133\4\29\5\6\6\29\145\4\130\29\151\4\29\136\4\29\4\29\29\134\4\130\29\5\131\29\130\6\130\5\29\5\29\135\6\133\29\137\8\29\29\6\6\17\139\29\175\4\5\4\4\134\5\131\29\19\133\4\3\135\5\17\137\8\17\17\164\29\4\4\29\4\29\132\4\29\151\4\29\4\29\137\4\5\4\4\136\5\4\29\29\132\4\29\3\29\134\5\29\137\8\29\29\131\4\159\29\4\130\21\142\17\21\17\130\21\5\5\133\21\137\8\137\10\21\5\21\5\21\5\13\14\13\14\6\6\135\4\29\163\4\131\29\141\5\6\132\5\17\5\5\132\4\138\5\29\163\5\29\135\21\5\133\21\29\21\21\132\17\131\21\17\17\164\29\170\4\6\6\131\5\6\133\5\6\5\5\6\6\5\5\4\137\8\133\17\133\4\6\6\5\5\131\4\130\5\4\130\6\4\4\134\6\130\4\131\5\140\4\5\6\6\5\5\133\6\5\4\6\137\8\130\6\5\21\21\165\0\29\0\132\29\0\29\29\170\1\17\3\130\1\130\200\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\168\4\29\131\4\29\29\160\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\142\4\29\184\4\29\131\4\29\29\194\4\29\29\130\5\136\17\147\10\130\29\143\4\137\21\133\29\213\0\29\29\133\1\29\29\12\132\235\4\21\17\144\4\22\153\4\13\14\130\29\202\4\130\17\130\9\135\4\134\29\145\4\130\5\6\136\29\146\4\5\5\6\17\17\136\29\145\4\5\5\139\29\140\4\29\130\4\29\5\5\139\29\179\4\5\5\6\134\5\135\6\5\6\6\138\5\130\17\3\130\17\19\4\5\29\29\137\8\133\29\137\10\133\29\133\17\12\131\17\130\5\26\5\137\8\133\29\162\4\3\180\4\134\29\132\4\5\5\161\4\5\4\132\29\197\4\137\29\158\4\29\130\5\131\6\5\5\130\6\131\29\6\6\5\133\6\130\5\131\29\21\130\29\17\17\137\8\157\4\29\29\132\4\138\29\171\4\131\29\153\4\133\29\137\8\10\130\29\161\21\150\4\5\5\6\6\5\29\29\17\17\180\4\6\5\6\134\5\29\5\6\5\6\6\135\5\133\6\137\5\29\29\5\137\8\133\29\137\8\133\29\134\17\3\133\17\29\29\141\5\7\177\5\142\29\131\5\6\174\4\5\6\132\5\6\5\132\6\5\6\6\135\4\29\17\17\137\8\134\17\137\21\136\5\136\21\130\17\5\5\6\157\4\6\131\5\6\6\5\5\6\130\5\4\4\137\8\171\4\5\6\5\5\130\6\5\6\130\5\6\6\135\29\131\17\163\4\135\6\135\5\6\6\5\5\130\29\132\17\137\8\130\29\130\4\137\8\157\4\133\3\17\17\136\1\0\1\132\29\170\0\29\29\130\0\135\17\135\29\130\5\17\140\5\6\134\5\131\4\5\133\4\5\4\4\6\5\5\4\132\29\171\1\190\3\140\1\3\161\1\164\3\191\5\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\135\0\133\1\29\29\133\0\29\29\135\1\135\0\135\1\135\0\133\1\29\29\133\0\29\29\135\1\29\0\29\0\29\0\29\0\135\1\135\0\141\1\29\29\135\1\135\2\135\1\135\2\135\1\135\2\132\1\29\1\1\131\0\2\20\1\130\20\130\1\29\1\1\131\0\2\130\20\131\1\29\29\1\1\131\0\29\130\20\135\1\132\0\130\20\29\29\130\1\29\1\1\131\0\2\20\20\29\138\22\132\26\133\12\17\17\15\16\13\15\15\16\13\15\135\17\23\24\132\26\22\136\17\15\16\131\17\11\11\130\17\18\13\14\138\17\18\17\11\137\17\22\132\26\29\137\26\10\3\29\29\133\10\130\18\13\14\3\137\10\130\18\13\14\144\3\164\19\138\29\140\5\131\7\5\130\7\139\5\142\29\21\21\0\131\21\0\21\21\1\130\0\1\1\130\0\1\21\0\21\21\18\132\0\133\21\0\21\0\21\0\21\131\0\21\1\131\0\1\131\4\1\21\21\1\1\0\0\132\18\0\131\1\21\18\21\21\1\21\143\10\162\9\0\1\131\9\10\21\21\131\29\132\18\132\21\18\18\131\21\18\21\21\18\21\21\18\134\21\18\158\21\18\18\21\21\18\21\18\158\21\130\139\18\135\21\13\14\13\14\147\21\18\18\134\21\13\14\208\21\18\157\21\152\18\167\21\133\18\199\21\149\29\138\21\148\29\187\10\205\21\149\10\129\182\21\18\136\21\18\181\21\135\18\238\21\18\129\247\21\13\14\13\14\13\14\13\14\13\14\13\14\13\14\157\10\171\21\132\18\13\14\158\18\13\14\13\14\13\14\13\14\13\14\143\18\129\255\21\129\130\18\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\190\18\13\14\13\14\159\18\13\14\130\129\18\175\21\148\18\21\21\133\18\166\21\29\29\129\137\21\175\0\175\1\0\1\130\0\1\1\0\1\0\1\0\1\131\0\1\0\1\1\0\133\1\3\3\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\133\21\0\1\0\1\130\5\0\1\132\29\131\17\10\17\17\165\1\29\1\132\29\1\29\29\183\4\134\29\3\17\141\29\5\150\4\136\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\159\5\17\17\15\16\15\16\130\17\15\16\17\15\16\136\17\12\17\17\12\17\15\16\17\17\15\16\13\14\13\14\13\14\13\14\132\17\3\137\17\12\12\131\17\12\17\13\140\17\21\21\130\17\13\14\13\14\13\14\13\14\12\29\29\17\17\13\14\155\29\153\21\29\216\21\139\29\129\213\21\153\29\143\21\22\130\17\21\3\4\9\13\14\13\14\13\14\13\14\13\14\21\21\13\14\13\14\13\14\13\14\12\13\14\14\21\136\9\131\5\6\6\12\132\3\21\21\130\9\3\4\17\21\21\29\213\4\29\29\5\5\20\20\3\3\4\12\217\4\17\130\3\4\132\29\170\4\29\221\4\29\21\21\131\10\137\21\159\4\165\21\136\29\21\143\4\158\21\29\137\10\157\21\135\10\21\142\10\159\21\137\10\166\21\142\10\130\191\21\4\179\189\29\4\191\21\4\129\163\253\29\149\4\3\136\246\4\130\29\182\21\136\29\167\4\133\3\17\17\130\139\4\3\130\17\143\4\137\8\4\4\147\29\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\4\5\130\7\17\137\5\17\3\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\3\3\5\5\197\4\137\9\5\5\133\17\135\29\150\20\136\3\20\20\0\1\0\1\0\1\0\1\0\1\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\3\135\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\3\20\20\0\1\0\1\4\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\132\0\1\132\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\131\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\131\29\0\141\29\131\3\0\1\4\3\3\1\134\4\5\130\4\5\131\4\5\150\4\6\6\5\5\6\131\21\5\130\29\133\10\21\21\19\21\133\29\179\4\131\17\135\29\6\6\177\4\143\6\5\5\135\29\17\17\137\8\133\29\145\5\133\4\130\17\4\17\4\4\5\137\8\155\4\135\5\17\17\150\4\138\5\6\6\138\29\17\156\4\130\29\130\5\6\174\4\5\6\6\131\5\6\6\5\5\130\6\140\17\29\3\137\8\131\29\17\17\132\4\5\3\136\4\137\8\132\4\29\168\4\133\5\6\6\5\5\6\6\5\5\136\29\130\4\5\135\4\5\6\29\29\137\8\29\29\131\17\143\4\3\133\4\130\21\4\6\5\6\177\4\5\4\130\5\4\4\5\5\132\4\5\5\4\5\4\151\29\4\4\3\17\17\138\4\6\5\5\6\6\17\17\4\3\3\6\5\137\29\133\4\29\29\133\4\29\29\133\4\136\29\134\4\29\134\4\29\170\1\20\131\3\136\1\3\20\20\0\0\29\29\207\1\162\4\6\6\5\6\6\5\6\6\17\6\5\29\29\137\8\133\29\4\215\161\29\4\139\29\150\4\131\29\176\4\131\29\27\134\253\29\27\27\253\29\27\27\135\253\29\27\28\177\253\29\28\130\237\4\29\29\233\4\165\29\134\1\139\29\132\1\132\29\4\5\137\4\18\140\4\29\132\4\29\4\29\4\4\29\4\4\29\235\4\144\20\143\21\130\234\4\14\13\143\21\191\4\21\21\181\4\135\21\159\29\139\4\19\130\21\143\5\134\17\13\14\17\133\29\143\5\17\12\12\11\11\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\17\17\13\14\131\17\130\11\130\17\29\131\17\12\13\14\13\14\13\14\130\17\18\12\130\18\29\17\19\17\17\131\29\132\4\29\129\134\4\29\29\26\29\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\13\14\17\13\14\17\17\137\4\3\172\4\3\3\158\4\130\29\133\4\29\29\133\4\29\29\133\4\29\29\130\4\130\29\19\19\18\20\21\19\19\29\21\131\18\21\21\137\29\130\26\21\21\29\29\139\4\29\153\4\29\146\4\29\4\4\29\142\4\29\29\141\4\161\29\250\4\132\29\130\17\131\29\172\10\130\29\136\21\180\9\131\10\144\21\10\10\130\21\29\140\21\130\29\21\174\29\172\21\5\129\129\29\156\4\130\29\176\4\142\29\5\154\10\131\29\159\4\131\10\136\29\147\4\9\135\4\9\132\29\165\4\132\5\132\29\157\4\29\17\163\4\131\29\135\4\17\132\9\169\29\167\0\167\1\205\4\29\29\137\8\133\29\163\0\131\29\163\1\131\29\167\4\135\29\179\4\138\29\17\138\0\29\142\0\29\134\0\29\0\0\29\138\1\29\142\1\29\134\1\29\1\1\130\29\179\4\139\29\130\182\4\136\29\149\4\137\29\135\4\151\29\133\3\29\169\3\29\141\3\191\29\133\4\29\29\4\29\171\4\29\4\4\130\29\4\29\29\150\4\29\17\135\10\150\4\21\21\134\10\158\4\135\29\136\10\175\29\146\4\29\4\4\132\29\132\10\149\4\133\10\130\29\17\153\4\132\29\17\153\4\165\29\183\4\131\29\10\10\4\4\143\10\29\29\173\10\4\130\5\29\5\5\132\29\131\5\131\4\29\130\4\29\156\4\29\29\130\5\131\29\5\136\10\134\29\136\17\134\29\156\4\10\10\17\156\4\130\10\159\29\135\4\21\155\4\5\5\131\29\132\10\134\17\136\29\181\4\130\29\134\17\149\4\29\29\135\10\146\4\132\29\135\10\145\4\134\29\131\17\139\29\134\10\207\29\200\4\182\29\178\0\140\29\178\1\134\29\133\10\163\4\131\5\135\29\137\8\133\29\137\8\131\4\3\4\149\0\130\29\132\5\12\3\149\1\135\29\18\18\129\207\29\158\10\29\169\4\29\5\5\12\29\29\4\4\143\29\130\4\3\4\4\29\20\20\132\5\17\135\21\149\4\29\143\5\156\4\137\10\4\135\29\149\4\138\5\131\10\132\17\149\29\145\4\131\5\131\17\165\29\148\4\134\10\147\29\150\4\136\29\6\5\6\180\4\142\5\134\17\131\29\147\10\137\8\5\4\4\5\5\4\136\29\130\5\6\172\4\130\6\131\5\6\6\5\5\17\17\26\131\17\5\137\29\26\29\29\152\4\134\29\137\8\133\29\130\5\163\4\132\5\6\135\5\29\137\8\131\17\4\6\6\4\135\29\162\4\5\17\17\4\136\29\5\5\6\175\4\130\6\136\5\6\6\131\4\131\17\131\5\17\6\5\137\8\4\17\4\130\17\29\147\10\138\29\145\4\29\152\4\130\6\130\5\6\6\5\6\5\5\133\17\5\4\4\5\189\29\134\4\29\4\29\131\4\29\142\4\29\137\4\17\133\29\174\4\5\130\6\135\5\132\29\137\8\133\29\5\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\5\5\4\6\6\5\131\6\29\29\6\6\29\29\130\6\29\29\4\133\29\6\132\29\132\4\6\6\29\29\134\5\130\29\132\5\138\29\137\4\29\4\29\29\4\29\165\4\29\4\130\6\133\5\29\6\29\29\6\29\131\6\29\6\6\5\6\5\4\5\4\17\17\29\17\17\135\29\5\5\156\29\180\4\130\6\135\5\6\6\130\5\6\5\131\4\132\17\137\8\17\17\29\17\5\130\4\157\29\175\4\130\6\133\5\6\5\131\6\5\5\6\5\5\4\4\17\4\135\29\137\8\129\165\29\174\4\130\6\131\5\29\29\131\6\5\5\6\5\5\150\17\131\4\5\5\161\29\175\4\130\6\135\5\6\6\5\6\5\5\130\17\4\138\29\137\8\133\29\140\17\146\29\170\4\5\6\5\6\6\133\5\6\5\4\17\133\29\137\8\133\29\147\8\155\29\154\4\29\29\5\6\5\6\6\131\5\6\132\5\131\29\137\8\10\10\130\17\21\134\4\129\184\29\171\4\130\6\136\5\6\5\5\17\227\29\159\0\159\1\137\8\136\10\139\29\135\4\29\29\4\29\29\135\4\29\4\4\29\151\4\133\6\29\6\6\29\29\5\5\6\5\4\6\4\6\5\130\17\136\29\137\8\197\29\135\4\29\29\166\4\130\6\131\5\29\29\5\5\131\6\5\4\17\4\6\154\29\4\137\5\167\4\133\5\6\4\131\5\135\17\5\135\29\4\133\5\6\6\130\5\173\4\140\5\6\5\5\130\17\4\132\17\140\29\200\4\134\29\137\17\4\212\29\5\6\130\5\6\5\6\215\29\160\4\17\141\29\137\8\133\29\136\4\29\164\4\6\134\5\29\133\5\6\5\4\132\17\137\29\137\8\146\10\130\29\17\17\157\4\29\29\149\5\29\6\134\5\6\5\5\6\5\5\200\29\134\4\29\4\4\29\165\4\133\5\130\29\5\29\5\5\29\134\5\4\5\135\29\137\8\133\29\133\4\29\4\4\29\159\4\132\6\29\5\5\29\6\6\5\6\5\4\134\29\137\8\133\29\168\4\3\4\4\131\29\137\8\133\29\5\4\129\237\29\146\4\5\5\6\6\17\17\134\29\5\5\4\6\140\4\29\161\4\6\6\132\5\130\29\6\6\5\6\5\140\17\137\8\5\212\29\4\142\29\148\10\135\21\131\19\144\21\140\29\17\135\153\4\229\29\239\9\132\17\138\9\129\195\4\139\29\130\182\9\146\136\29\224\4\17\17\140\29\136\175\4\143\26\5\133\4\142\5\137\29\159\154\4\132\29\132\198\4\181\184\29\157\4\139\5\130\6\130\5\137\8\141\197\29\132\184\4\134\29\158\4\29\137\8\131\29\17\17\206\4\29\137\8\133\29\157\4\29\29\132\5\17\137\29\175\4\134\5\132\17\131\21\131\3\17\21\137\29\137\8\29\134\10\29\148\4\132\29\146\4\131\175\29\130\3\167\4\3\3\130\17\137\8\129\197\29\159\0\159\1\150\10\131\17\132\29\152\0\29\29\152\1\171\29\202\4\131\29\5\4\182\6\134\29\131\5\140\3\191\29\3\3\17\3\5\138\29\6\6\3\3\130\9\136\29\4\175\253\29\137\219\4\163\29\4\4\158\29\4\222\29\242\4\140\29\4\135\143\29\4\141\29\178\4\188\156\29\131\3\29\134\3\29\3\3\29\130\168\4\136\29\4\156\29\130\4\29\29\4\141\29\132\4\134\29\131\139\4\146\131\29\234\4\132\29\140\4\130\29\136\4\134\29\137\4\29\29\21\5\5\17\131\26\158\219\29\129\239\21\137\8\130\21\130\29\131\179\21\133\29\150\21\29\130\21\135\29\130\18\143\21\141\18\29\29\173\5\29\29\150\5\136\29\243\21\187\29\129\245\21\137\29\166\21\5\5\187\21\6\6\130\5\130\21\133\6\135\26\135\5\21\21\134\5\157\21\131\5\129\147\21\130\5\21\137\29\130\6\135\21\5\5\21\21\6\159\21\6\6\189\29\147\10\139\29\147\10\139\29\214\21\136\29\152\10\129\134\29\153\0\153\1\153\0\134\1\29\145\1\153\0\153\1\0\29\0\0\29\29\0\29\29\0\0\29\29\131\0\29\135\0\131\1\29\1\29\134\1\29\138\1\153\0\153\1\0\0\29\131\0\29\29\135\0\29\134\0\29\153\1\0\0\29\131\0\29\132\0\29\0\130\29\134\0\29\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\156\1\29\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\0\1\29\29\177\8\131\255\21\182\5\131\21\177\5\135\21\5\141\21\5\21\21\132\17\142\29\132\5\29\142\5\207\29\156\18\135\226\29\137\1\4\180\1\0\134\1\0\1\0\1\1\0\130\1\0\149\1\0\1\0\1\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\4\4\141\29\134\1\181\29\178\3\134\5\29\144\5\29\29\134\5\29\5\5\29\132\5\132\29\189\3\160\29\5\239\29\172\4\130\29\134\5\134\3\29\29\137\8\131\29\4\21\130\191\29\157\4\5\144\29\171\4\131\5\137\8\132\29\19\131\207\29\154\4\3\131\5\137\8\129\213\29\157\4\5\5\4\137\8\131\29\17\129\191\29\158\4\29\130\4\5\4\4\5\134\4\5\5\132\4\5\135\29\4\3\129\223\29\134\4\29\131\4\29\4\4\29\142\4\29\129\196\4\29\29\136\10\134\5\168\29\161\0\161\1\134\5\3\131\29\137\8\131\29\17\17\134\144\29\186\10\21\130\10\19\131\10\203\29\172\10\21\142\10\129\193\29\131\4\29\154\4\29\4\4\29\4\29\29\4\29\137\4\29\131\4\29\4\29\4\133\29\4\131\29\4\29\4\29\4\29\130\4\29\4\4\29\4\29\29\4\29\4\29\4\29\4\29\4\29\4\4\29\4\29\29\131\4\29\134\4\29\131\4\29\131\4\29\4\29\137\4\29\144\4\132\29\130\4\29\132\4\29\144\4\179\29\18\18\130\141\29\171\21\131\29\227\21\139\29\142\21\29\29\142\21\29\142\21\29\164\21\137\29\140\10\129\161\21\182\29\156\21\140\29\171\21\131\29\136\21\134\29\21\21\141\29\133\21\129\153\29\129\250\21\132\20\133\217\21\29\29\144\21\130\29\140\21\130\29\129\219\21\131\29\139\21\131\29\155\21\131\29\183\21\135\29\137\21\133\29\167\21\135\29\157\21\29\29\139\21\131\29\21\21\141\29\136\18\166\29\130\215\21\135\29\141\21\29\29\140\21\130\29\198\21\29\21\130\29\145\21\29\140\21\130\29\139\21\132\29\129\146\21\29\219\21\137\8\21\136\132\29\4\130\205\221\29\4\159\29\4\160\189\29\4\4\129\220\29\4\29\4\173\139\29\4\29\29\4\186\174\29\4\142\29\4\132\235\29\4\147\161\29\132\157\4\139\225\29\4\166\200\29\4\132\29\4\160\221\29\4\4\161\199\29\4\130\183\133\29\4\216\189\29\4\168\135\192\29\26\157\29\223\26\255\29\129\239\5\131\252\143\29\28\131\255\251\29\28\29\29\28\131\255\251\29\28"
++  "\159\25\22\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\160\25\22\17\131\19\21\17\20\21\4\15\18\26\21\20\21\18\10\10\20\1\17\17\20\10\4\16\130\10\17\150\0\18\134\0\151\1\18\135\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\130\1\0\0\1\0\1\0\0\1\130\0\1\1\131\0\1\0\0\1\130\0\130\1\0\0\1\0\0\1\0\1\0\1\0\0\1\0\1\1\0\1\0\0\1\130\0\1\0\1\
++  \\0\0\1\1\4\0\130\1\131\4\0\2\1\0\2\1\0\2\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\2\1\0\1\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\134\1\0\0\1\0\0\1\1\0\1\131\0\1\0\1\0\1\0\1\0\196\1\4\4\153\1\145\3\131\20\139\3\141\20\132\3\134\20\3\20\3\144\20\239\5\0\1\0\1\3\20\0\1\29\29\3\130\1\17\0\131\29\20\20\0\17\130\0\29\0\29\0\0\1\144\0\29\136\0\162\1\0\1\1\130\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\132\1\0\1\18\0\1\0\0\1\1\178\0\175\1\0\1\0\1\0\1\0\1\
++  \\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\21\132\5\7\7\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\29\165\0\29\3\3\133\17\168\1\17\12\3\3\21\21\19\29\172\5\12\5\17\5\5\17\5\5\17\130\5\133\29\154\4\131\29\131\4\17\17\138\29\133\26\130\18\17\17\19\17\17\21\21\138\5\17\26\
++  \\130\17\159\4\3\137\4\148\5\137\8\131\17\4\4\5\226\4\17\4\134\5\26\21\133\5\3\3\5\5\21\131\5\4\4\137\8\130\4\21\21\4\141\17\29\26\4\5\157\4\154\5\29\29\216\4\138\5\4\141\29\137\8\160\4\136\5\3\3\21\130\17\3\29\29\5\19\19\149\4\131\5\3\136\5\3\130\5\3\132\5\29\29\142\17\29\152\4\130\5\29\29\17\29\138\4\132\29\151\4\20\134\4\26\26\132\29\136\5\168\4\3\151\5\26\159\5\6\181\4\5\6\5\4\130\6\135\5\131\6\5\6\6\4\134\5\137\4\5\5\17\17\137\8\17\3\142\4\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\130\29\131\4\29\29\5\4\130\6\131\5\29\29\6\6\29\29\6\6\5\4\135\29\6\131\29\4\4\29\130\4\5\5\29\29\137\8\4\4\19\19\133\10\21\19\4\17\5\29\29\5\5\6\29\133\4\131\29\4\4\29\29\149\4\29\134\4\29\4\4\29\4\4\29\4\4\29"
++  <> "\29\5\29\130\6\5\5\131\29\5\5\29\29\130\5\130\29\5\134\29\131\4\29\4\134\29\137\8\5\5\130\4\5\17\137\29\5\5\6\29\136\4\29\130\4\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\130\6\132\5\29\5\5\6\29\6\6\5\29\29\4\142\29\4\4\5\5\29\29\137\8\17\19\134\29\4\133\5\29\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\6\5\6\131\5\29\29\6\6\29\29\6\6\5\132\29\131\5\6\131\29\4\4\29\130\4\5\5\29\29\137\8\21\4\133\10\137\29\5\4\29\133\4\130\29\130\4\29\131\4\130\29\4\4\29\4\29\4\4\130\29\4\4\130\29\130\4\130\29\139\4\131\29\6\6\5\6\6\130\29\130\6\29\130\6\5\29\29\4\133\29\6\141\29\137\8\130\10\133\21\19\21\132\29\5\130\6\5\135\4\29\130\4\29\150\4\29\143\4\29\29\5\4\130\5\131\6\29\130\5\29\131\5\134"
++  <> "\29\5\5\29\130\4\29\4\4\29\29\4\4\5\5\29\29\137\8\134\29\17\134\10\21\4\5\6\6\17\135\4\29\130\4\29\150\4\29\137\4\29\132\4\29\29\5\4\6\5\132\6\29\5\6\6\29\6\6\5\5\134\29\6\6\132\29\130\4\29\4\4\5\5\29\29\137\8\29\4\4\6\139\29\5\5\6\6\136\4\29\130\4\29\168\4\5\5\4\130\6\131\5\29\130\6\29\130\6\5\4\21\131\29\130\4\6\134\10\130\4\5\5\29\29\137\8\136\10\21\133\4\29\5\6\6\29\145\4\130\29\151\4\29\136\4\29\4\29\29\134\4\130\29\5\131\29\130\6\130\5\29\5\29\135\6\133\29\137\8\29\29\6\6\17\139\29\175\4\5\4\4\134\5\131\29\19\133\4\3\135\5\17\137\8\17\17\164\29\4\4\29\4\29\132\4\29\151\4\29\4\29\137\4\5\4\4\136\5\4\29\29\132\4\29\3\29\134\5\29\137\8\29\29\131\4\159\29\4\130\21\142\17\21\17\130\21\5\5\133\21\137\8\137\10"
++  <> "\21\5\21\5\21\5\13\14\13\14\6\6\135\4\29\163\4\131\29\141\5\6\132\5\17\5\5\132\4\138\5\29\163\5\29\135\21\5\133\21\29\21\21\132\17\131\21\17\17\164\29\170\4\6\6\131\5\6\133\5\6\5\5\6\6\5\5\4\137\8\133\17\133\4\6\6\5\5\131\4\130\5\4\130\6\4\4\134\6\130\4\131\5\140\4\5\6\6\5\5\133\6\5\4\6\137\8\130\6\5\21\21\165\0\29\0\132\29\0\29\29\170\1\17\3\130\1\130\200\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\168\4\29\131\4\29\29\160\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\142\4\29\184\4\29\131\4\29\29\194\4\29\29\130\5\136\17\147\10\130\29\143\4\137\21\133\29\213\0\29\29\133\1\29\29\12\132\235\4\21\17\144\4\22\153\4\13\14\130\29\202\4\130\17\130\9\135\4\134\29\145\4\130\5\6\136\29\146\4\5\5\6\17\17\136\29\145\4\5\5\139\29\140\4\29\130\4"
++  <> "\29\5\5\139\29\179\4\5\5\6\134\5\135\6\5\6\6\138\5\130\17\3\130\17\19\4\5\29\29\137\8\133\29\137\10\133\29\133\17\12\131\17\130\5\26\5\137\8\133\29\162\4\3\180\4\134\29\132\4\5\5\161\4\5\4\132\29\197\4\137\29\158\4\29\130\5\131\6\5\5\130\6\131\29\6\6\5\133\6\130\5\131\29\21\130\29\17\17\137\8\157\4\29\29\132\4\138\29\171\4\131\29\153\4\133\29\137\8\10\130\29\161\21\150\4\5\5\6\6\5\29\29\17\17\180\4\6\5\6\134\5\29\5\6\5\6\6\135\5\133\6\137\5\29\29\5\137\8\133\29\137\8\133\29\134\17\3\133\17\29\29\141\5\7\177\5\142\29\131\5\6\174\4\5\6\132\5\6\5\132\6\5\6\6\135\4\29\17\17\137\8\134\17\137\21\136\5\136\21\130\17\5\5\6\157\4\6\131\5\6\6\5\5\6\130\5\4\4\137\8\171\4\5\6\5\5\130\6\5\6\130\5\6\6\135\29\131\17\163\4\135\6\135\5\6"
++  <> "\6\5\5\130\29\132\17\137\8\130\29\130\4\137\8\157\4\133\3\17\17\136\1\0\1\132\29\170\0\29\29\130\0\135\17\135\29\130\5\17\140\5\6\134\5\131\4\5\133\4\5\4\4\6\5\5\4\132\29\171\1\190\3\140\1\3\161\1\164\3\191\5\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1"
++  <> "\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\135\0\133\1\29\29\133\0\29\29\135\1\135\0\135\1\135\0\133\1\29\29\133\0\29\29\135\1\29\0\29\0\29\0\29\0\135\1\135\0\141\1\29\29\135\1\135\2\135\1\135\2\135\1\135\2\132\1\29\1\1\131\0\2\20\1\130\20\130\1\29\1\1\131\0\2\130\20\131\1\29\29\1\1\131\0\29\130\20\135\1\132\0\130\20\29\29\130\1\29\1\1\131\0\2\20\20\29\138\22\132\26\133\12\17\17\15\16\13\15\15\16\13\15\135\17\23\24\132\26\22\136\17\15\16\131\17\11\11\130\17\18\13\14\138\17\18\17\11\137\17\22\132\26\29\137\26\10\3\29\29\133\10\130\18\13\14\3\137\10\130\18\13\14\144\3\164\19\138\29\140\5\131\7\5\130\7\139"
++  <> "\5\142\29\21\21\0\131\21\0\21\21\1\130\0\1\1\130\0\1\21\0\21\21\18\132\0\133\21\0\21\0\21\0\21\131\0\21\1\131\0\1\131\4\1\21\21\1\1\0\0\132\18\0\131\1\21\18\21\21\1\21\143\10\162\9\0\1\131\9\10\21\21\131\29\132\18\132\21\18\18\131\21\18\21\21\18\21\21\18\134\21\18\158\21\18\18\21\21\18\21\18\158\21\130\139\18\135\21\13\14\13\14\147\21\18\18\134\21\13\14\208\21\18\157\21\152\18\167\21\133\18\199\21\149\29\138\21\148\29\187\10\205\21\149\10\129\182\21\18\136\21\18\181\21\135\18\238\21\18\129\247\21\13\14\13\14\13\14\13\14\13\14\13\14\13\14\157\10\171\21\132\18\13\14\158\18\13\14\13\14\13\14\13\14\13\14\143\18\129\255\21\129\130\18\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\190\18\13\14\13\14\159\18\13\14\130\129\18\175\21\148\18\21\21\133\18\166\21\29\29\129\137\21\175"
++  <> "\0\175\1\0\1\130\0\1\1\0\1\0\1\0\1\131\0\1\0\1\1\0\133\1\3\3\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\133\21\0\1\0\1\130\5\0\1\132\29\131\17\10\17\17\165\1\29\1\132\29\1\29\29\183\4\134\29\3\17\141\29\5\150\4\136\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\159\5\17\17\15\16\15\16\130\17\15\16\17\15\16\136\17\12\17\17\12\17\15\16\17\17\15\16\13\14\13\14\13\14\13\14\132\17\3\137\17\12\12\131\17\12\17\13\140\17\21\21\130\17\13\14\13\14\13\14\13\14\12\29"
++  <> "\29\17\17\13\14\155\29\153\21\29\216\21\139\29\129\213\21\153\29\143\21\22\130\17\21\3\4\9\13\14\13\14\13\14\13\14\13\14\21\21\13\14\13\14\13\14\13\14\12\13\14\14\21\136\9\131\5\6\6\12\132\3\21\21\130\9\3\4\17\21\21\29\213\4\29\29\5\5\20\20\3\3\4\12\217\4\17\130\3\4\132\29\170\4\29\221\4\29\21\21\131\10\137\21\159\4\165\21\136\29\21\143\4\158\21\29\137\10\157\21\135\10\21\142\10\159\21\137\10\166\21\142\10\130\191\21\4\179\189\29\4\191\21\4\129\163\253\29\149\4\3\136\246\4\130\29\182\21\136\29\167\4\133\3\17\17\130\139\4\3\130\17\143\4\137\8\4\4\147\29\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\4\5\130\7\17\137\5\17\3\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1"
++  <> "\0\1\0\1\0\1\0\1\3\3\5\5\197\4\137\9\5\5\133\17\135\29\150\20\136\3\20\20\0\1\0\1\0\1\0\1\0\1\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\3\135\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\3\20\20\0\1\0\1\4\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\132\0\1\132\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\131\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\131\29\0\141\29\131\3\0\1\4\3\3\1\134\4\5\130\4\5\131\4\5\150\4\6\6\5\5\6\131\21\5\130\29\133\10\21\21\19\21\133\29\179\4\131\17\135\29\6\6\177\4\143\6\5"
++  <> "\5\135\29\17\17\137\8\133\29\145\5\133\4\130\17\4\17\4\4\5\137\8\155\4\135\5\17\17\150\4\138\5\6\6\138\29\17\156\4\130\29\130\5\6\174\4\5\6\6\131\5\6\6\5\5\130\6\140\17\29\3\137\8\131\29\17\17\132\4\5\3\136\4\137\8\132\4\29\168\4\133\5\6\6\5\5\6\6\5\5\136\29\130\4\5\135\4\5\6\29\29\137\8\29\29\131\17\143\4\3\133\4\130\21\4\6\5\6\177\4\5\4\130\5\4\4\5\5\132\4\5\5\4\5\4\151\29\4\4\3\17\17\138\4\6\5\5\6\6\17\17\4\3\3\6\5\137\29\133\4\29\29\133\4\29\29\133\4\136\29\134\4\29\134\4\29\170\1\20\131\3\136\1\3\20\20\0\0\29\29\207\1\162\4\6\6\5\6\6\5\6\6\17\6\5\29\29\137\8\133\29\4\215\161\29\4\139\29\150\4\131\29\176\4\131\29\27\134\253\29\27\27\253\29\27\27\135\253\29\27\28\177\253\29\28\130\237\4\29\29\233\4\165\29\134"
++  <> "\1\139\29\132\1\132\29\4\5\137\4\18\140\4\29\132\4\29\4\29\4\4\29\4\4\29\235\4\144\20\143\21\130\234\4\14\13\143\21\191\4\21\21\181\4\135\21\159\29\139\4\19\130\21\143\5\134\17\13\14\17\133\29\143\5\17\12\12\11\11\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\17\17\13\14\131\17\130\11\130\17\29\131\17\12\13\14\13\14\13\14\130\17\18\12\130\18\29\17\19\17\17\131\29\132\4\29\129\134\4\29\29\26\29\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\13\14\17\13\14\17\17\137\4\3\172\4\3\3\158\4\130\29\133\4\29\29\133\4\29\29\133\4\29\29\130\4\130\29\19\19\18\20\21\19\19\29\21\131\18\21\21\137\29\130\26\21\21\29\29\139\4\29\153\4\29\146\4\29\4\4\29\142\4\29\29\141\4\161\29\250\4\132\29\130\17\131\29\172\10\130\29\136\21\180\9"
++  <> "\131\10\144\21\10\10\130\21\29\140\21\130\29\21\174\29\172\21\5\129\129\29\156\4\130\29\176\4\142\29\5\154\10\131\29\159\4\131\10\136\29\147\4\9\135\4\9\132\29\165\4\132\5\132\29\157\4\29\17\163\4\131\29\135\4\17\132\9\169\29\167\0\167\1\205\4\29\29\137\8\133\29\163\0\131\29\163\1\131\29\167\4\135\29\179\4\138\29\17\138\0\29\142\0\29\134\0\29\0\0\29\138\1\29\142\1\29\134\1\29\1\1\130\29\179\4\139\29\130\182\4\136\29\149\4\137\29\135\4\151\29\133\3\29\169\3\29\141\3\191\29\133\4\29\29\4\29\171\4\29\4\4\130\29\4\29\29\150\4\29\17\135\10\150\4\21\21\134\10\158\4\135\29\136\10\175\29\146\4\29\4\4\132\29\132\10\149\4\133\10\130\29\17\153\4\132\29\17\153\4\165\29\183\4\131\29\10\10\4\4\143\10\29\29\173\10\4\130\5\29\5\5\132\29\131\5\131\4\29\130\4\29\156\4\29\29\130\5\131\29\5\136\10\134\29"
++  <> "\136\17\134\29\156\4\10\10\17\156\4\130\10\159\29\135\4\21\155\4\5\5\131\29\132\10\134\17\136\29\181\4\130\29\134\17\149\4\29\29\135\10\146\4\132\29\135\10\145\4\134\29\131\17\139\29\134\10\207\29\200\4\182\29\178\0\140\29\178\1\134\29\133\10\163\4\131\5\135\29\137\8\133\29\137\8\131\4\3\4\149\0\130\29\132\5\12\3\149\1\135\29\18\18\129\207\29\158\10\29\169\4\29\5\5\12\29\29\4\4\143\29\130\4\3\4\4\29\20\20\132\5\17\135\21\149\4\29\143\5\156\4\137\10\4\135\29\149\4\138\5\131\10\132\17\149\29\145\4\131\5\131\17\165\29\148\4\134\10\147\29\150\4\136\29\6\5\6\180\4\142\5\134\17\131\29\147\10\137\8\5\4\4\5\5\4\136\29\130\5\6\172\4\130\6\131\5\6\6\5\5\17\17\26\131\17\5\137\29\26\29\29\152\4\134\29\137\8\133\29\130\5\163\4\132\5\6\135\5\29\137\8\131\17\4\6\6\4\135\29\162\4\5\17\17"
++  <> "\4\136\29\5\5\6\175\4\130\6\136\5\6\6\131\4\131\17\131\5\17\6\5\137\8\4\17\4\130\17\29\147\10\138\29\145\4\29\152\4\130\6\130\5\6\6\5\6\5\5\133\17\5\4\4\5\189\29\134\4\29\4\29\131\4\29\142\4\29\137\4\17\133\29\174\4\5\130\6\135\5\132\29\137\8\133\29\5\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\5\5\4\6\6\5\131\6\29\29\6\6\29\29\130\6\29\29\4\133\29\6\132\29\132\4\6\6\29\29\134\5\130\29\132\5\138\29\137\4\29\4\29\29\4\29\165\4\29\4\130\6\133\5\29\6\29\29\6\29\131\6\29\6\6\5\6\5\4\5\4\17\17\29\17\17\135\29\5\5\156\29\180\4\130\6\135\5\6\6\130\5\6\5\131\4\132\17\137\8\17\17\29\17\5\130\4\157\29\175\4\130\6\133\5\6\5\131\6\5\5\6\5\5\4\4\17\4\135\29\137\8\129\165\29\174\4\130\6\131\5\29\29"
++  <> "\131\6\5\5\6\5\5\150\17\131\4\5\5\161\29\175\4\130\6\135\5\6\6\5\6\5\5\130\17\4\138\29\137\8\133\29\140\17\146\29\170\4\5\6\5\6\6\133\5\6\5\4\17\133\29\137\8\133\29\147\8\155\29\154\4\29\29\5\6\5\6\6\131\5\6\132\5\131\29\137\8\10\10\130\17\21\134\4\129\184\29\171\4\130\6\136\5\6\5\5\17\227\29\159\0\159\1\137\8\136\10\139\29\135\4\29\29\4\29\29\135\4\29\4\4\29\151\4\133\6\29\6\6\29\29\5\5\6\5\4\6\4\6\5\130\17\136\29\137\8\197\29\135\4\29\29\166\4\130\6\131\5\29\29\5\5\131\6\5\4\17\4\6\154\29\4\137\5\167\4\133\5\6\4\131\5\135\17\5\135\29\4\133\5\6\6\130\5\173\4\140\5\6\5\5\130\17\4\132\17\140\29\200\4\134\29\137\17\4\212\29\5\6\130\5\6\5\6\215\29\160\4\17\141\29\137\8\133\29\136\4\29\164\4\6\134\5\29\133\5\6\5\4\132\17"
++  <> "\137\29\137\8\146\10\130\29\17\17\157\4\29\29\149\5\29\6\134\5\6\5\5\6\5\5\200\29\134\4\29\4\4\29\165\4\133\5\130\29\5\29\5\5\29\134\5\4\5\135\29\137\8\133\29\133\4\29\4\4\29\159\4\132\6\29\5\5\29\6\6\5\6\5\4\134\29\137\8\133\29\168\4\3\4\4\131\29\137\8\133\29\5\4\129\237\29\146\4\5\5\6\6\17\17\134\29\5\5\4\6\140\4\29\161\4\6\6\132\5\130\29\6\6\5\6\5\140\17\137\8\5\212\29\4\142\29\148\10\135\21\131\19\144\21\140\29\17\135\153\4\229\29\239\9\132\17\138\9\129\195\4\139\29\130\182\9\146\136\29\224\4\17\17\140\29\136\175\4\143\26\5\133\4\142\5\137\29\159\154\4\132\29\132\198\4\181\184\29\157\4\139\5\130\6\130\5\137\8\141\197\29\132\184\4\134\29\158\4\29\137\8\131\29\17\17\206\4\29\137\8\133\29\157\4\29\29\132\5\17\137\29\175\4\134\5\132\17\131\21\131\3\17\21\137"
++  <> "\29\137\8\29\134\10\29\148\4\132\29\146\4\131\175\29\130\3\167\4\3\3\130\17\137\8\129\197\29\159\0\159\1\150\10\131\17\132\29\152\0\29\29\152\1\171\29\202\4\131\29\5\4\182\6\134\29\131\5\140\3\191\29\3\3\17\3\5\138\29\6\6\3\3\130\9\136\29\4\175\253\29\137\219\4\163\29\4\4\158\29\4\222\29\242\4\140\29\4\135\143\29\4\141\29\178\4\188\156\29\131\3\29\134\3\29\3\3\29\130\168\4\136\29\4\156\29\130\4\29\29\4\141\29\132\4\134\29\131\139\4\146\131\29\234\4\132\29\140\4\130\29\136\4\134\29\137\4\29\29\21\5\5\17\131\26\158\219\29\129\239\21\137\8\130\21\130\29\131\179\21\133\29\150\21\29\130\21\135\29\130\18\143\21\141\18\29\29\173\5\29\29\150\5\136\29\243\21\187\29\129\245\21\137\29\166\21\5\5\187\21\6\6\130\5\130\21\133\6\135\26\135\5\21\21\134\5\157\21\131\5\129\147\21\130\5\21\137\29\130\6\135\21\5\5"
++  <> "\21\21\6\159\21\6\6\189\29\147\10\139\29\147\10\139\29\214\21\136\29\152\10\129\134\29\153\0\153\1\153\0\134\1\29\145\1\153\0\153\1\0\29\0\0\29\29\0\29\29\0\0\29\29\131\0\29\135\0\131\1\29\1\29\134\1\29\138\1\153\0\153\1\0\0\29\131\0\29\29\135\0\29\134\0\29\153\1\0\0\29\131\0\29\132\0\29\0\130\29\134\0\29\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\156\1\29\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\0\1\29\29\177\8\131\255\21\182\5\131\21\177\5\135\21\5\141\21\5\21\21\132\17\142\29\132\5\29\142\5\207\29\156\18\135\226\29\137\1\4\180\1\0\134\1\0\1\0\1\1\0\130\1\0\149\1\0\1\0\1\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\4\4\141\29"
++  <> "\134\1\181\29\178\3\134\5\29\144\5\29\29\134\5\29\5\5\29\132\5\132\29\189\3\160\29\5\239\29\172\4\130\29\134\5\134\3\29\29\137\8\131\29\4\21\130\191\29\157\4\5\144\29\171\4\131\5\137\8\132\29\19\131\207\29\154\4\3\131\5\137\8\129\213\29\157\4\5\5\4\137\8\131\29\17\129\191\29\158\4\29\130\4\5\4\4\5\134\4\5\5\132\4\5\135\29\4\3\129\223\29\134\4\29\131\4\29\4\4\29\142\4\29\129\196\4\29\29\136\10\134\5\168\29\161\0\161\1\134\5\3\131\29\137\8\131\29\17\17\134\144\29\186\10\21\130\10\19\131\10\203\29\172\10\21\142\10\129\193\29\131\4\29\154\4\29\4\4\29\4\29\29\4\29\137\4\29\131\4\29\4\29\4\133\29\4\131\29\4\29\4\29\4\29\130\4\29\4\4\29\4\29\29\4\29\4\29\4\29\4\29\4\29\4\4\29\4\29\29\131\4\29\134\4\29\131\4\29\131\4\29\4\29\137\4\29\144\4\132\29\130\4\29\132"
++  <> "\4\29\144\4\179\29\18\18\130\141\29\171\21\131\29\227\21\139\29\142\21\29\29\142\21\29\142\21\29\164\21\137\29\140\10\129\161\21\182\29\156\21\140\29\171\21\131\29\136\21\134\29\21\21\141\29\133\21\129\153\29\129\250\21\132\20\133\217\21\29\29\144\21\130\29\140\21\130\29\129\219\21\131\29\139\21\131\29\155\21\131\29\183\21\135\29\137\21\133\29\167\21\135\29\157\21\29\29\139\21\131\29\21\21\141\29\136\18\166\29\130\215\21\135\29\141\21\29\29\140\21\130\29\198\21\29\21\130\29\145\21\29\140\21\130\29\139\21\132\29\129\146\21\29\219\21\137\8\21\136\132\29\4\130\205\221\29\4\159\29\4\160\189\29\4\4\129\220\29\4\29\4\173\139\29\4\29\29\4\186\174\29\4\142\29\4\132\235\29\4\147\161\29\132\157\4\139\225\29\4\166\200\29\4\132\29\4\160\221\29\4\4\161\199\29\4\130\183\133\29\4\216\189\29\4\168\135\192\29\26\157\29\223\26\255\29\129\239\5\131\252\143\29\28\131"
++  <> "\255\251\29\28\29\29\28\131\255\251\29\28"
+ 
+ tcTable :: [(Int, Int, Int)]
+ tcTable =
+diff --git a/mhs/MHSPrelude.hs b/mhs/MHSPrelude.hs
+index f53beda2..2ccda50e 100644
+--- a/mhs/MHSPrelude.hs
++++ b/mhs/MHSPrelude.hs
+@@ -32,6 +32,7 @@ module MHSPrelude(
+   module Data.Tuple,
+   module Data.Typeable,
+   module System.IO.Base,
++  module Text.Read,
+   module Text.Show,
+   first, second,
+   mhsError,
+@@ -86,6 +87,7 @@ import Data.Tuple(fst, snd, curry, uncurry)
+ import System.IO.Base(IO, putChar, putStr, putStrLn, print, getLine, getContents, interact,
+                       FilePath, readFile, writeFile, appendFile,
+                       cprint, cuprint)
++import Text.Read(readMaybe)
+ import Text.Show(Show(..), ShowS, shows, showChar, showString, showParen)
+ import {-# SOURCE #-} Data.Typeable
+ import Primitives(_wordSize, _isWindows)
 diff --git a/src/MicroHs/Expr.hs b/src/MicroHs/Expr.hs
-index 84578594..bd05f1bc 100644
+index 399b6b72..e12cfd4c 100644
 --- a/src/MicroHs/Expr.hs
 +++ b/src/MicroHs/Expr.hs
-@@ -57,11 +57,11 @@ module MicroHs.Expr(
-   dropForallContext,
+@@ -59,6 +59,7 @@ module MicroHs.Expr(
    ) where
- import qualified Prelude(); import MHSPrelude hiding ((<>))
-+import Data.Int
+ import qualified Prelude(); import MHSPrelude
+ import Data.ByteString(ByteString)
++import Data.Int(Int64)
  import Data.List
  import Data.Maybe
  import MicroHs.Builtin
- import MicroHs.Ident
--import {-# SOURCE #-} MicroHs.TCMonad(TCState)
- import Text.PrettyPrint.HughesPJLite
- 
- type IdentModule = Ident
-@@ -96,8 +96,6 @@ data EDef
-   | Pattern LHS EPat (Maybe [Eqn])
-   | StandDeriving DerStrategy Int EConstraint
-   | DfltSign Ident EType                      -- only in class declarations
--  -- Only used by interactive system to load a cached TCState to avoid import processing
--  | SetTCState TCState
- --DEBUG  deriving (Show)
- 
- instance NFData EDef where
-@@ -118,7 +116,6 @@ instance NFData EDef where
-   rnf (Pattern a b c) = rnf a `seq` rnf b `seq` rnf c
-   rnf (StandDeriving a b c) = rnf a `seq` rnf b `seq` rnf c
-   rnf (DfltSign a b) = rnf a `seq` rnf b
--  rnf (SetTCState a) = seq a ()
- 
- data ImpType = ImpNormal | ImpBoot
-   deriving (Eq)
-@@ -900,7 +897,6 @@ ppEDef def =
-     Pattern lhs@(i,_) p meqns -> text "pattern" <+> ppLHS lhs <+> text "=" <+> ppExpr p <+> maybe empty (ppWhere (text ";") . (:[]) . Fcn i) meqns
-     StandDeriving _s _narg ct -> text "deriving instance" <+> ppEType ct
-     DfltSign i t -> text "default" <+> ppIdent i <+> text "::" <+> ppEType t
--    SetTCState _ -> text "SetTCState ..."
- 
- ppDerivings :: [Deriving] -> Doc
- ppDerivings = sep . map ppDeriving
 diff --git a/src/MicroHs/Interactive.hs b/src/MicroHs/Interactive.hs
-index ebb33b43..7b70064a 100644
+index 7b91d8bd..a1d69107 100644
 --- a/src/MicroHs/Interactive.hs
 +++ b/src/MicroHs/Interactive.hs
-@@ -295,11 +295,11 @@ compile file = do
-   let mdl@(EModule mn es _) = parseDie pTopModule "" file
-   defs <- updateTCStateCache mdl
-   (_, tcstate, _) <- gets isCComp
--  let mdl' = EModule mn es (SetTCState tcstate : defs)
-+  let mdl' = EModule mn es defs
-   flgs <- gets isFlags
-   cash <- gets isCache
- --  putStrLnI $ " tryCompile compile " ++ show mdl'
--  ((dmdl, _, tcstate'), _) <- liftIO $ runStateIO (compileInteractive flgs mdl') cash
-+  ((dmdl, _, tcstate'), _) <- liftIO $ runStateIO (compileInteractive flgs mdl' $ Just tcstate) cash
-   cmdl <- liftIO $ evaluate $ compileToCombinators dmdl
- --  putStrLnI $ " tryCompile dmdl = " ++ (show $ tBindingsOf dmdl)
-   return (tBindingsOf cmdl, tcstate')
-@@ -398,7 +398,7 @@ updateTCStateCache (EModule mn es ds) = do
-     cash <- gets isCache
- --    putStrLnI "*** update tcstate"
-     let mdl' = addPreludeImport mdl
--    ((_, syms, tcstate), ch) <- liftIO $ runStateIO (compileInteractive flgs mdl') cash
-+    ((_, syms, tcstate), ch) <- liftIO $ runStateIO (compileInteractive flgs mdl' Nothing) cash
-     let idmap = translateMap $ concatMap tBindingsOf $ cachedModules ch
- --    putStrLnI $ "*** update isFast " ++ show nImps
-     modify $ \ is -> is{ isCComp = (nImps, tcstate, idmap), isCache = ch, isSymbols = syms }
-diff --git a/src/MicroHs/Parse.hs b/src/MicroHs/Parse.hs
-index 821718a7..6a68a01a 100644
---- a/src/MicroHs/Parse.hs
-+++ b/src/MicroHs/Parse.hs
-@@ -791,7 +791,7 @@ pDo = do
-     case last ss of
-       SThen e ->
-         pure $ EDo q [SRec (init ss), SThen e]
--      _ -> fail "mdo"
-+      _ -> Control.Monad.Fail.fail "mdo"
-    else
-     pure (EDo q ss)
+@@ -28,7 +28,6 @@ import System.FilePath
+ import System.IO
+ import System.IO.TimeMilli
+ import Text.Printf
+-import Text.Read(readMaybe)
+ --import System.IO.TimeMilli
  
-diff --git a/src/MicroHs/TCMonad.hs-boot b/src/MicroHs/TCMonad.hs-boot
-deleted file mode 100644
-index f88ad533..00000000
---- a/src/MicroHs/TCMonad.hs-boot
-+++ /dev/null
-@@ -1,2 +0,0 @@
--module MicroHs.TCMonad where
--data TCState
-diff --git a/src/MicroHs/TypeCheck.hs b/src/MicroHs/TypeCheck.hs
-index 47f2b461..db7f3527 100644
---- a/src/MicroHs/TypeCheck.hs
-+++ b/src/MicroHs/TypeCheck.hs
-@@ -2,7 +2,7 @@
- -- See LICENSE file for full license.
- {-# OPTIONS_GHC -Wno-incomplete-uni-patterns -Wno-unused-imports -Wno-unused-do-bind #-}
- module MicroHs.TypeCheck(
--  typeCheck,
-+  typeCheck, typeCheck', filterImports,
-   TModule(..), showTModule,
-   GlobTables, emptyGlobTables, mergeGlobTables,
-   impossible, impossibleShow,
-@@ -102,35 +102,34 @@ type Sigma = EType
- type Rho   = EType
+ defaultEditor :: String
+diff --git a/src/MicroHs/Main.hs b/src/MicroHs/Main.hs
+index aff0f432..3e70706e 100644
+--- a/src/MicroHs/Main.hs
++++ b/src/MicroHs/Main.hs
+@@ -564,25 +564,22 @@ addEmbedPkgs flags ds | null (embedPkgs flags) = return ds
+   return $ map rep ds
  
- typeCheck :: Flags -> GlobTables -> ImpType -> [(ImportSpec, TModule a)] -> EModule -> (TModule [EDef], GlobTables, Symbols, TCState)
--typeCheck flags globs impt aimps (EModule mn exps defs) =
-+typeCheck flags globs impt aimps mdl@(EModule mn exps defs) =
- --  trace (unlines $ map (showTModuleExps . snd) aimps) $
--  let
--    imps = map filterImports aimps
--    tc =
--      case defs of
--        SetTCState tcs : _ -> tcs  -- hack to set the saved TCState
--        _ -> mkTCState mn globs imps
--  in case tcRun (tcDefs flags impt defs) tc of
--       (tds, tcs) ->
--         let
--           thisMdl = (mn, mkTModule tds tcs)
--           impMdls = [(fromMaybe m mm, tm) | (ImportSpec _ _ m mm _, tm) <- imps]
--           allMdls = thisMdl : impMdls
--           (texps, vexps) =
--             unzip $ map (getTVExps impMap (typeTable tcs) (valueTable tcs) (assocTable tcs)) exps
--             where impMap = M.fromListWith (++) [(i, [m]) | (i, m) <- allMdls]
--           fexps = map (tFixDefs . snd) allMdls
--           sexps = synTable tcs
--           dexps = dataTable tcs
--           iexps = instTable tcs
--           ctbl  = classTable tcs
--           dflts = M.fromList $ filter ((`elem` ds) . fst) $ M.toList $ defaults tcs
--                 where ds = [ tyQIdent $ expLookup ti (typeTable tcs) | ExpDefault ti <- exps ]
--         in  ( tModule mn (nubBy ((==) `on` fst) (concat fexps)) (concat texps) (concat vexps) dflts tds
--             , GlobTables { gSynTable = sexps, gDataTable = dexps, gClassTable = ctbl, gInstInfo = iexps }
--             , (typeTable tcs, valueTable tcs)
--             , tcs
--             )
-+  let imps = map filterImports aimps
-+  in typeCheck' flags impt imps mdl $ mkTCState mn globs imps
+ expandPath :: Maybe FilePath -> FilePath -> IO FilePath
+-expandPath (Just s) f = do
+-  m <- lookupEnv mHSPKG
+-  when (isNothing m) $
+-    setEnv mHSPKG s
+-  setEnv "VERSION" mhsVersion
+-  expandEnv f
+-expandPath Nothing  f = do
+-  setEnv "VERSION" mhsVersion
+-  expandEnv f
+-
+-expandEnv :: String -> IO String
+-expandEnv "" = return ""
+-expandEnv ('$':cs) = do
++expandPath = expandEnv . expandEnvLookup
 +
-+typeCheck' :: Flags -> ImpType -> [(ImportSpec, TModule a)] -> EModule -> TCState -> (TModule [EDef], GlobTables, Symbols, TCState)
-+typeCheck' flags impt imps (EModule mn exps defs) tc =
-+  case tcRun (tcDefs flags impt defs) tc of
-+    (tds, tcs) ->
-+      let
-+        thisMdl = (mn, mkTModule tds tcs)
-+        impMdls = [(fromMaybe m mm, tm) | (ImportSpec _ _ m mm _, tm) <- imps]
-+        allMdls = thisMdl : impMdls
-+        (texps, vexps) =
-+          unzip $ map (getTVExps impMap (typeTable tcs) (valueTable tcs) (assocTable tcs)) exps
-+          where impMap = M.fromListWith (++) [(i, [m]) | (i, m) <- allMdls]
-+        fexps = map (tFixDefs . snd) allMdls
-+        sexps = synTable tcs
-+        dexps = dataTable tcs
-+        iexps = instTable tcs
-+        ctbl  = classTable tcs
-+        dflts = M.fromList $ filter ((`elem` ds) . fst) $ M.toList $ defaults tcs
-+              where ds = [ tyQIdent $ expLookup ti (typeTable tcs) | ExpDefault ti <- exps ]
-+      in  ( tModule mn (nubBy ((==) `on` fst) (concat fexps)) (concat texps) (concat vexps) dflts tds
-+          , GlobTables { gSynTable = sexps, gDataTable = dexps, gClassTable = ctbl, gInstInfo = iexps }
-+          , (typeTable tcs, valueTable tcs)
-+          , tcs
-+          )
- 
- -- A hack to force evaluation of errors.
- -- This should be redone to all happen in the T monad.
-diff --git a/src/Text/ParserComb.hs b/src/Text/ParserComb.hs
-index 5b0e8753..6efd5a3f 100644
---- a/src/Text/ParserComb.hs
-+++ b/src/Text/ParserComb.hs
-@@ -115,7 +115,7 @@ instance TokenMachine tm t => Alternative (Prsr tm t) where
-       r -> r
++expandEnvLookup :: Maybe FilePath -> String -> IO String
++expandEnvLookup (Just s) mHSPKG = fromMaybe s <$> lookupEnv mHSPKG
++expandEnvLookup _ "VERSION" = return mhsVersion
++expandEnvLookup _ name = fromMaybe "" <$> lookupEnv name
++
++expandEnv :: (String -> IO String) -> String -> IO String
++expandEnv _ "" = return ""
++expandEnv f ('$':cs) = do
+   let (name, rest) = span isMacroName cs
+       isMacroName c = isAlphaNum c || c == '_'
+-  repl <- fromMaybe "" <$> lookupEnv name
+-  (repl ++) <$> expandEnv rest
+-expandEnv (c:cs) =
+-  (c :) <$> expandEnv cs
++  repl <- f name
++  (repl ++) <$> expandEnv f rest
++expandEnv f (c:cs) =
++  (c :) <$> expandEnv f cs
  
- instance TokenMachine tm t => MonadPlus (Prsr tm t) where
--  mzero = fail "mzero"
-+  mzero = F.fail "mzero"
-   mplus = (<|>)
+ copyFileBS :: FilePath -> FilePath -> IO ()
+ copyFileBS src dst = BS.readFile src >>= BS.writeFile dst
+diff --git a/src/MicroHs/Version.hs b/src/MicroHs/Version.hs
+index b53283a0..75855167 100644
+--- a/src/MicroHs/Version.hs
++++ b/src/MicroHs/Version.hs
+@@ -2,7 +2,7 @@
+ module MicroHs.Version(
+   version,
+   ) where
+-import qualified Prelude()
++import qualified Prelude(); import MHSPrelude
+ import Data.Version
  
- satisfy :: forall tm t . TokenMachine tm t => String -> (t -> Bool) -> Prsr tm t t
+ version :: Version
diff --git a/pkgs/development/compilers/microhs/patches/link-math.patch b/pkgs/development/compilers/microhs/patches/link-math.patch
deleted file mode 100644
index a9df7bf53cbe..000000000000
--- a/pkgs/development/compilers/microhs/patches/link-math.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-commit beaea6f66e4f53d617418a4c155b9a14e2c9327e
-Author: Alex Tunstall <alex@tunstall.xyz>
-Date:   Fri Mar 20 06:52:08 2026 +0000
-
-    Add -lm to default link flags
-    
-    MicroHs should always link with -lm because its RTS requires it.
-
-diff --git a/src/MicroHs/Flags.hs b/src/MicroHs/Flags.hs
-index e20797c6..df89730e 100644
---- a/src/MicroHs/Flags.hs
-+++ b/src/MicroHs/Flags.hs
-@@ -54,7 +54,7 @@ defaultFlags dir = Flags {
-   doCPP      = False,
-   cppArgs    = [],
-   cArgs      = [],
--  lArgs      = [],
-+  lArgs      = ["-lm"],
-   compress   = False,
-   base64     = False,
-   buildPkg   = Nothing,
diff --git a/pkgs/development/compilers/microhs/patches/simple-unicode.patch b/pkgs/development/compilers/microhs/patches/simple-unicode.patch
deleted file mode 100644
index ac32c35d9952..000000000000
--- a/pkgs/development/compilers/microhs/patches/simple-unicode.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-commit bf89dce66a0833c1ace0a253ef597531435a6798
-Author: Alex Tunstall <alex@tunstall.xyz>
-Date:   Tue Sep 23 04:48:17 2025 +0100
-
-    Disable Unicode support for Hugs bootstrap
-
-diff --git a/lib/Data/Char/Unicode.hs b/lib/Data/Char/Unicode.hs
-index 4bb46cc2..7180e2d7 100644
---- a/lib/Data/Char/Unicode.hs
-+++ b/lib/Data/Char/Unicode.hs
-@@ -207,23 +207,12 @@ decompressRLE = BS.pack . de 0 . BS.unpack
- -- XXX Instead of having a totally decompressed (large!) bytestring,
- -- we could build a search tree from the RLE encoding.
- generalCategory :: Char -> GeneralCategory
--generalCategory c =
--  let i = primOrd c
--  in  if i < 0 || i >= BS.length bytestringGCTable then
--        NotAssigned
--      else
--        toEnum (fromEnum (BS.primBSindex bytestringGCTable i))
--
--bytestringGCTable :: BS.ByteString
--bytestringGCTable = decompressRLE compressedGCTable
-+generalCategory c = error "generalCategory: unsupported"
- 
- -- These tables are generated by unicode/UniParse.hs
- -- This is for Unicode 17.0.0
- unicodeVersion :: Version
- unicodeVersion = makeVersion [17,0,0]
--compressedGCTable :: ByteString
--compressedGCTable =
--  "\159\25\22\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\160\25\22\17\131\19\21\17\20\21\4\15\18\26\21\20\21\18\10\10\20\1\17\17\20\10\4\16\130\10\17\150\0\18\134\0\151\1\18\135\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\130\1\0\0\1\0\1\0\0\1\130\0\1\1\131\0\1\0\0\1\130\0\130\1\0\0\1\0\0\1\0\1\0\1\0\0\1\0\1\1\0\1\0\0\1\130\0\1\0\1\0\0\1\1\4\0\130\1\131\4\0\2\1\0\2\1\0\2\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\2\1\0\1\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\134\1\0\0\1\0\0\1\1\0\1\131\0\1\0\1\0\1\0\1\0\196\1\4\4\153\1\145\3\131\20\139\3\141\20\132\3\134\20\3\20\3\144\20\239\5\0\1\0\1\3\20\0\1\29\29\3\130\1\17\0\131\29\20\20\0\17\130\0\29\0\29\0\0\1\144\0\29\136\0\162\1\0\1\1\130\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\132\1\0\1\18\0\1\0\0\1\1\178\0\175\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\21\132\5\7\7\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\29\165\0\29\29\3\133\17\168\1\17\12\29\29\21\21\19\29\172\5\12\5\17\5\5\17\5\5\17\5\135\29\154\4\131\29\131\4\17\17\138\29\133\26\130\18\17\17\19\17\17\21\21\138\5\17\26\130\17\159\4\3\137\4\148\5\137\8\131\17\4\4\5\226\4\17\4\134\5\26\21\133\5\3\3\5\5\21\131\5\4\4\137\8\130\4\21\21\4\141\17\29\26\4\5\157\4\154\5\29\29\216\4\138\5\4\141\29\137\8\160\4\136\5\3\3\21\130\17\3\29\29\5\19\19\149\4\131\5\3\136\5\3\130\5\3\132\5\29\29\142\17\29\152\4\130\5\29\29\17\29\138\4\132\29\151\4\20\134\4\26\26\132\29\136\5\168\4\3\151\5\26\159\5\6\181\4\5\6\5\4\130\6\135\5\131\6\5\6\6\4\134\5\137\4\5\5\17\17\137\8\17\3\142\4\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\130\29\131\4\29\29\5\4\130\6\131\5\29\29\6\6\29\29\6\6\5\4\135\29\6\131\29\4\4\29\130\4\5\5\29\29\137\8\4\4\19\19\133\10\21\19\4\17\5\29\29\5\5\6\29\133\4\131\29\4\4\29\29\149\4\29\134\4\29\4\4\29\4\4\29\4\4\29\29\5\29\130\6\5\5\131\29\5\5\29\29\130\5\130\29\5\134\29\131\4\29\4\134\29\137\8\5\5\130\4\5\17\137\29\5\5\6\29\136\4\29\130\4\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\130\6\132\5\29\5\5\6\29\6\6\5\29\29\4\142\29\4\4\5\5\29\29\137\8\17\19\134\29\4\133\5\29\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\29\5\4\6\5\6\131\5\29\29\6\6\29\29\6\6\5\134\29\5\5\6\131\29\4\4\29\130\4\5\5\29\29\137\8\21\4\133\10\137\29\5\4\29\133\4\130\29\130\4\29\131\4\130\29\4\4\29\4\29\4\4\130\29\4\4\130\29\130\4\130\29\139\4\131\29\6\6\5\6\6\130\29\130\6\29\130\6\5\29\29\4\133\29\6\141\29\137\8\130\10\133\21\19\21\132\29\5\130\6\5\135\4\29\130\4\29\150\4\29\143\4\29\29\5\4\130\5\131\6\29\130\5\29\131\5\134\29\5\5\29\130\4\29\4\4\29\29\4\4\5\5\29\29\137\8\134\29\17\134\10\21\4\5\6\6\17\135\4\29\130\4\29\150\4\29\137\4\29\132\4\29\29\5\4\6\5\132\6\29\5\6\6\29\6\6\5\5\134\29\6\6\132\29\130\4\29\4\4\5\5\29\29\137\8\29\4\4\6\139\29\5\5\6\6\136\4\29\130\4\29\168\4\5\5\4\130\6\131\5\29\130\6\29\130\6\5\4\21\131\29\130\4\6\134\10\130\4\5\5\29\29\137\8\136\10\21\133\4\29\5\6\6\29\145\4\130\29\151\4\29\136\4\29\4\29\29\134\4\130\29\5\131\29\130\6\130\5\29\5\29\135\6\133\29\137\8\29\29\6\6\17\139\29\175\4\5\4\4\134\5\131\29\19\133\4\3\135\5\17\137\8\17\17\164\29\4\4\29\4\29\132\4\29\151\4\29\4\29\137\4\5\4\4\136\5\4\29\29\132\4\29\3\29\134\5\29\137\8\29\29\131\4\159\29\4\130\21\142\17\21\17\130\21\5\5\133\21\137\8\137\10\21\5\21\5\21\5\13\14\13\14\6\6\135\4\29\163\4\131\29\141\5\6\132\5\17\5\5\132\4\138\5\29\163\5\29\135\21\5\133\21\29\21\21\132\17\131\21\17\17\164\29\170\4\6\6\131\5\6\133\5\6\5\5\6\6\5\5\4\137\8\133\17\133\4\6\6\5\5\131\4\130\5\4\130\6\4\4\134\6\130\4\131\5\140\4\5\6\6\5\5\133\6\5\4\6\137\8\130\6\5\21\21\165\0\29\0\132\29\0\29\29\170\1\17\3\130\1\130\200\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\168\4\29\131\4\29\29\160\4\29\131\4\29\29\134\4\29\4\29\131\4\29\29\142\4\29\184\4\29\131\4\29\29\194\4\29\29\130\5\136\17\147\10\130\29\143\4\137\21\133\29\213\0\29\29\133\1\29\29\12\132\235\4\21\17\144\4\22\153\4\13\14\130\29\202\4\130\17\130\9\135\4\134\29\145\4\130\5\6\136\29\146\4\5\5\6\17\17\136\29\145\4\5\5\139\29\140\4\29\130\4\29\5\5\139\29\179\4\5\5\6\134\5\135\6\5\6\6\138\5\130\17\3\130\17\19\4\5\29\29\137\8\133\29\137\10\133\29\133\17\12\131\17\130\5\26\5\137\8\133\29\162\4\3\180\4\134\29\132\4\5\5\161\4\5\4\132\29\197\4\137\29\158\4\29\130\5\131\6\5\5\130\6\131\29\6\6\5\133\6\130\5\131\29\21\130\29\17\17\137\8\157\4\29\29\132\4\138\29\171\4\131\29\153\4\133\29\137\8\10\130\29\161\21\150\4\5\5\6\6\5\29\29\17\17\180\4\6\5\6\134\5\29\5\6\5\6\6\135\5\133\6\137\5\29\29\5\137\8\133\29\137\8\133\29\134\17\3\133\17\29\29\141\5\7\158\5\29\29\139\5\147\29\131\5\6\174\4\5\6\132\5\6\5\132\6\5\6\6\135\4\29\17\17\137\8\134\17\137\21\136\5\136\21\130\17\5\5\6\157\4\6\131\5\6\6\5\5\6\130\5\4\4\137\8\171\4\5\6\5\5\130\6\5\6\130\5\6\6\135\29\131\17\163\4\135\6\135\5\6\6\5\5\130\29\132\17\137\8\130\29\130\4\137\8\157\4\133\3\17\17\136\1\0\1\132\29\170\0\29\29\130\0\135\17\135\29\130\5\17\140\5\6\134\5\131\4\5\133\4\5\4\4\6\5\5\4\132\29\171\1\190\3\140\1\3\161\1\164\3\191\5\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\136\1\135\0\133\1\29\29\133\0\29\29\135\1\135\0\135\1\135\0\133\1\29\29\133\0\29\29\135\1\29\0\29\0\29\0\29\0\135\1\135\0\141\1\29\29\135\1\135\2\135\1\135\2\135\1\135\2\132\1\29\1\1\131\0\2\20\1\130\20\130\1\29\1\1\131\0\2\130\20\131\1\29\29\1\1\131\0\29\130\20\135\1\132\0\130\20\29\29\130\1\29\1\1\131\0\2\20\20\29\138\22\132\26\133\12\17\17\15\16\13\15\15\16\13\15\135\17\23\24\132\26\22\136\17\15\16\131\17\11\11\130\17\18\13\14\138\17\18\17\11\137\17\22\132\26\29\137\26\10\3\29\29\133\10\130\18\13\14\3\137\10\130\18\13\14\29\140\3\130\29\161\19\141\29\140\5\131\7\5\130\7\139\5\142\29\21\21\0\131\21\0\21\21\1\130\0\1\1\130\0\1\21\0\21\21\18\132\0\133\21\0\21\0\21\0\21\131\0\21\1\131\0\1\131\4\1\21\21\1\1\0\0\132\18\0\131\1\21\18\21\21\1\21\143\10\162\9\0\1\131\9\10\21\21\131\29\132\18\132\21\18\18\131\21\18\21\21\18\21\21\18\134\21\18\158\21\18\18\21\21\18\21\18\158\21\130\139\18\135\21\13\14\13\14\147\21\18\18\134\21\13\14\208\21\18\157\21\152\18\167\21\133\18\199\21\149\29\138\21\148\29\187\10\205\21\149\10\129\182\21\18\136\21\18\181\21\135\18\238\21\18\129\247\21\13\14\13\14\13\14\13\14\13\14\13\14\13\14\157\10\171\21\132\18\13\14\158\18\13\14\13\14\13\14\13\14\13\14\143\18\129\255\21\129\130\18\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\190\18\13\14\13\14\159\18\13\14\130\129\18\175\21\148\18\21\21\133\18\166\21\29\29\129\137\21\175\0\175\1\0\1\130\0\1\1\0\1\0\1\0\1\131\0\1\0\1\1\0\133\1\3\3\130\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\1\133\21\0\1\0\1\130\5\0\1\132\29\131\17\10\17\17\165\1\29\1\132\29\1\29\29\183\4\134\29\3\17\141\29\5\150\4\136\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\134\4\29\159\5\17\17\15\16\15\16\130\17\15\16\17\15\16\136\17\12\17\17\12\17\15\16\17\17\15\16\13\14\13\14\13\14\13\14\132\17\3\137\17\12\12\131\17\12\17\13\140\17\21\21\130\17\13\14\13\14\13\14\13\14\12\161\29\153\21\29\216\21\139\29\129\213\21\153\29\143\21\22\130\17\21\3\4\9\13\14\13\14\13\14\13\14\13\14\21\21\13\14\13\14\13\14\13\14\12\13\14\14\21\136\9\131\5\6\6\12\132\3\21\21\130\9\3\4\17\21\21\29\213\4\29\29\5\5\20\20\3\3\4\12\217\4\17\130\3\4\132\29\170\4\29\221\4\29\21\21\131\10\137\21\159\4\165\21\136\29\21\143\4\158\21\29\137\10\157\21\135\10\21\142\10\159\21\137\10\166\21\142\10\130\191\21\4\179\189\29\4\191\21\4\129\163\253\29\149\4\3\136\246\4\130\29\182\21\136\29\167\4\133\3\17\17\130\139\4\3\130\17\143\4\137\8\4\4\147\29\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\4\5\130\7\17\137\5\17\3\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\3\3\5\5\197\4\137\9\5\5\133\17\135\29\150\20\136\3\20\20\0\1\0\1\0\1\0\1\0\1\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\3\135\1\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\3\20\20\0\1\0\1\4\0\1\0\130\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\132\0\1\132\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\131\0\1\0\1\0\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\1\0\147\29\131\3\0\1\4\3\3\1\134\4\5\130\4\5\131\4\5\150\4\6\6\5\5\6\131\21\5\130\29\133\10\21\21\19\21\133\29\179\4\131\17\135\29\6\6\177\4\143\6\5\5\135\29\17\17\137\8\133\29\145\5\133\4\130\17\4\17\4\4\5\137\8\155\4\135\5\17\17\150\4\138\5\6\6\138\29\17\156\4\130\29\130\5\6\174\4\5\6\6\131\5\6\6\5\5\130\6\140\17\29\3\137\8\131\29\17\17\132\4\5\3\136\4\137\8\132\4\29\168\4\133\5\6\6\5\5\6\6\5\5\136\29\130\4\5\135\4\5\6\29\29\137\8\29\29\131\17\143\4\3\133\4\130\21\4\6\5\6\177\4\5\4\130\5\4\4\5\5\132\4\5\5\4\5\4\151\29\4\4\3\17\17\138\4\6\5\5\6\6\17\17\4\3\3\6\5\137\29\133\4\29\29\133\4\29\29\133\4\136\29\134\4\29\134\4\29\170\1\20\131\3\136\1\3\20\20\131\29\207\1\162\4\6\6\5\6\6\5\6\6\17\6\5\29\29\137\8\133\29\4\215\161\29\4\139\29\150\4\131\29\176\4\131\29\27\134\253\29\27\27\253\29\27\27\135\253\29\27\28\177\253\29\28\130\237\4\29\29\233\4\165\29\134\1\139\29\132\1\132\29\4\5\137\4\18\140\4\29\132\4\29\4\29\4\4\29\4\4\29\235\4\144\20\143\21\130\234\4\14\13\143\21\191\4\21\21\181\4\135\21\159\29\139\4\19\130\21\143\5\134\17\13\14\17\133\29\143\5\17\12\12\11\11\13\14\13\14\13\14\13\14\13\14\13\14\13\14\13\14\17\17\13\14\131\17\130\11\130\17\29\131\17\12\13\14\13\14\13\14\130\17\18\12\130\18\29\17\19\17\17\131\29\132\4\29\129\134\4\29\29\26\29\130\17\19\130\17\13\14\17\18\17\12\17\17\137\8\17\17\130\18\17\17\153\0\13\17\14\20\11\20\153\1\13\18\14\18\13\14\17\13\14\17\17\137\4\3\172\4\3\3\158\4\130\29\133\4\29\29\133\4\29\29\133\4\29\29\130\4\130\29\19\19\18\20\21\19\19\29\21\131\18\21\21\137\29\130\26\21\21\29\29\139\4\29\153\4\29\146\4\29\4\4\29\142\4\29\29\141\4\161\29\250\4\132\29\130\17\131\29\172\10\130\29\136\21\180\9\131\10\144\21\10\10\130\21\29\140\21\130\29\21\174\29\172\21\5\129\129\29\156\4\130\29\176\4\142\29\5\154\10\131\29\159\4\131\10\136\29\147\4\9\135\4\9\132\29\165\4\132\5\132\29\157\4\29\17\163\4\131\29\135\4\17\132\9\169\29\167\0\167\1\205\4\29\29\137\8\133\29\163\0\131\29\163\1\131\29\167\4\135\29\179\4\138\29\17\138\0\29\142\0\29\134\0\29\0\0\29\138\1\29\142\1\29\134\1\29\1\1\130\29\179\4\139\29\130\182\4\136\29\149\4\137\29\135\4\151\29\133\3\29\169\3\29\136\3\196\29\133\4\29\29\4\29\171\4\29\4\4\130\29\4\29\29\150\4\29\17\135\10\150\4\21\21\134\10\158\4\135\29\136\10\175\29\146\4\29\4\4\132\29\132\10\149\4\133\10\130\29\17\153\4\132\29\17\153\4\165\29\183\4\131\29\10\10\4\4\143\10\29\29\173\10\4\130\5\29\5\5\132\29\131\5\131\4\29\130\4\29\156\4\29\29\130\5\131\29\5\136\10\134\29\136\17\134\29\156\4\10\10\17\156\4\130\10\159\29\135\4\21\155\4\5\5\131\29\132\10\134\17\136\29\181\4\130\29\134\17\149\4\29\29\135\10\146\4\132\29\135\10\145\4\134\29\131\17\139\29\134\10\207\29\200\4\182\29\178\0\140\29\178\1\134\29\133\10\163\4\131\5\135\29\137\8\133\29\137\8\131\4\3\4\149\0\130\29\132\5\12\3\149\1\135\29\18\18\129\207\29\158\10\29\169\4\29\5\5\12\29\29\4\4\143\29\130\4\3\4\4\135\29\17\135\21\160\29\133\5\156\4\137\10\4\135\29\149\4\138\5\131\10\132\17\149\29\145\4\131\5\131\17\165\29\148\4\134\10\147\29\150\4\136\29\6\5\6\180\4\142\5\134\17\131\29\147\10\137\8\5\4\4\5\5\4\136\29\130\5\6\172\4\130\6\131\5\6\6\5\5\17\17\26\131\17\5\137\29\26\29\29\152\4\134\29\137\8\133\29\130\5\163\4\132\5\6\135\5\29\137\8\131\17\4\6\6\4\135\29\162\4\5\17\17\4\136\29\5\5\6\175\4\130\6\136\5\6\6\131\4\131\17\131\5\17\6\5\137\8\4\17\4\130\17\29\147\10\138\29\145\4\29\152\4\130\6\130\5\6\6\5\6\5\5\133\17\5\4\4\5\189\29\134\4\29\4\29\131\4\29\142\4\29\137\4\17\133\29\174\4\5\130\6\135\5\132\29\137\8\133\29\5\5\6\6\29\135\4\29\29\4\4\29\29\149\4\29\134\4\29\4\4\29\132\4\29\5\5\4\6\6\5\131\6\29\29\6\6\29\29\130\6\29\29\4\133\29\6\132\29\132\4\6\6\29\29\134\5\130\29\132\5\138\29\137\4\29\4\29\29\4\29\165\4\29\4\130\6\133\5\29\6\29\29\6\29\131\6\29\6\6\5\6\5\4\5\4\17\17\29\17\17\135\29\5\5\156\29\180\4\130\6\135\5\6\6\130\5\6\5\131\4\132\17\137\8\17\17\29\17\5\130\4\157\29\175\4\130\6\133\5\6\5\131\6\5\5\6\5\5\4\4\17\4\135\29\137\8\129\165\29\174\4\130\6\131\5\29\29\131\6\5\5\6\5\5\150\17\131\4\5\5\161\29\175\4\130\6\135\5\6\6\5\6\5\5\130\17\4\138\29\137\8\133\29\140\17\146\29\170\4\5\6\5\6\6\133\5\6\5\4\17\133\29\137\8\133\29\147\8\155\29\154\4\29\29\5\6\5\6\6\131\5\6\132\5\131\29\137\8\10\10\130\17\21\134\4\129\184\29\171\4\130\6\136\5\6\5\5\17\227\29\159\0\159\1\137\8\136\10\139\29\135\4\29\29\4\29\29\135\4\29\4\4\29\151\4\133\6\29\6\6\29\29\5\5\6\5\4\6\4\6\5\130\17\136\29\137\8\197\29\135\4\29\29\166\4\130\6\131\5\29\29\5\5\131\6\5\4\17\4\6\154\29\4\137\5\167\4\133\5\6\4\131\5\135\17\5\135\29\4\133\5\6\6\130\5\173\4\140\5\6\5\5\130\17\4\132\17\140\29\200\4\134\29\137\17\213\29\5\6\130\5\6\5\6\215\29\160\4\17\141\29\137\8\133\29\136\4\29\164\4\6\134\5\29\133\5\6\5\4\132\17\137\29\137\8\146\10\130\29\17\17\157\4\29\29\149\5\29\6\134\5\6\5\5\6\5\5\200\29\134\4\29\4\4\29\165\4\133\5\130\29\5\29\5\5\29\134\5\4\5\135\29\137\8\133\29\133\4\29\4\4\29\159\4\132\6\29\5\5\29\6\6\5\6\5\4\134\29\137\8\133\29\168\4\3\4\4\131\29\137\8\129\245\29\146\4\5\5\6\6\17\17\134\29\5\5\4\6\140\4\29\161\4\6\6\132\5\130\29\6\6\5\6\5\140\17\137\8\5\212\29\4\142\29\148\10\135\21\131\19\144\21\140\29\17\135\153\4\229\29\238\9\29\132\17\138\29\129\195\4\148\203\29\224\4\17\17\140\29\136\175\4\143\26\5\133\4\142\5\137\29\159\154\4\132\29\132\198\4\181\184\29\157\4\139\5\130\6\130\5\137\8\141\197\29\132\184\4\134\29\158\4\29\137\8\131\29\17\17\206\4\29\137\8\133\29\157\4\29\29\132\5\17\137\29\175\4\134\5\132\17\131\21\131\3\17\21\137\29\137\8\29\134\10\29\148\4\132\29\146\4\131\175\29\130\3\167\4\3\3\130\17\137\8\129\197\29\159\0\159\1\150\10\131\17\132\29\152\0\29\29\152\1\171\29\202\4\131\29\5\4\182\6\134\29\131\5\140\3\191\29\3\3\17\3\5\138\29\6\6\3\3\130\9\136\29\4\175\253\29\137\214\4\168\29\4\4\156\29\4\224\29\242\4\195\252\29\131\3\29\134\3\29\3\3\29\130\162\4\142\29\4\156\29\130\4\29\29\4\141\29\131\4\135\29\131\139\4\146\131\29\234\4\132\29\140\4\130\29\136\4\134\29\137\4\29\29\21\5\5\17\131\26\158\219\29\129\239\21\137\8\130\21\130\29\131\179\21\133\29\150\21\142\29\143\21\18\142\29\173\5\29\29\150\5\136\29\243\21\187\29\129\245\21\137\29\166\21\29\29\187\21\6\6\130\5\130\21\133\6\135\26\135\5\21\21\134\5\157\21\131\5\188\21\148\29\193\21\130\5\21\249\29\147\10\139\29\147\10\139\29\214\21\136\29\152\10\129\134\29\153\0\153\1\153\0\134\1\29\145\1\153\0\153\1\0\29\0\0\29\29\0\29\29\0\0\29\29\131\0\29\135\0\131\1\29\1\29\134\1\29\138\1\153\0\153\1\0\0\29\131\0\29\29\135\0\29\134\0\29\153\1\0\0\29\131\0\29\132\0\29\0\130\29\134\0\29\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\153\1\153\0\155\1\29\29\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\152\0\18\152\1\18\133\1\0\1\29\29\177\8\131\255\21\182\5\131\21\177\5\135\21\5\141\21\5\21\21\132\17\142\29\132\5\29\142\5\136\207\29\137\1\4\147\1\133\29\133\1\129\212\29\134\5\29\144\5\29\29\134\5\29\5\5\29\132\5\132\29\189\3\160\29\5\239\29\172\4\130\29\134\5\134\3\29\29\137\8\131\29\4\21\130\191\29\157\4\5\144\29\171\4\131\5\137\8\132\29\19\131\207\29\154\4\3\131\5\137\8\129\213\29\157\4\5\5\4\137\8\131\29\17\129\191\29\158\4\29\130\4\5\4\4\5\134\4\5\5\132\4\5\135\29\4\3\129\223\29\134\4\29\131\4\29\4\4\29\142\4\29\129\196\4\29\29\136\10\134\5\168\29\161\0\161\1\134\5\3\131\29\137\8\131\29\17\17\134\144\29\186\10\21\130\10\19\131\10\203\29\172\10\21\142\10\129\193\29\131\4\29\154\4\29\4\4\29\4\29\29\4\29\137\4\29\131\4\29\4\29\4\133\29\4\131\29\4\29\4\29\4\29\130\4\29\4\4\29\4\29\29\4\29\4\29\4\29\4\29\4\29\4\4\29\4\29\29\131\4\29\134\4\29\131\4\29\131\4\29\4\29\137\4\29\144\4\132\29\130\4\29\132\4\29\144\4\179\29\18\18\130\141\29\171\21\131\29\227\21\139\29\142\21\29\29\142\21\29\142\21\29\164\21\137\29\140\10\129\160\21\183\29\156\21\140\29\171\21\131\29\136\21\134\29\21\21\141\29\133\21\129\153\29\129\250\21\132\20\133\216\21\130\29\144\21\130\29\140\21\130\29\129\217\21\133\29\139\21\131\29\21\142\29\139\21\131\29\183\21\135\29\137\21\133\29\167\21\135\29\157\21\29\29\139\21\131\29\21\21\141\29\136\18\166\29\130\215\21\135\29\141\21\29\29\140\21\130\29\138\21\130\29\184\21\29\21\131\29\143\21\29\29\139\21\131\29\137\21\134\29\129\146\21\29\219\21\137\8\21\136\132\29\4\130\205\221\29\4\159\29\4\160\189\29\4\4\129\219\29\4\29\29\4\173\139\29\4\29\29\4\186\174\29\4\142\29\4\132\235\29\4\147\161\29\132\157\4\139\225\29\4\166\200\29\4\132\29\4\160\221\29\4\4\161\199\29\4\171\151\134\29\26\157\29\223\26\255\29\129\239\5\131\252\143\29\28\131\255\251\29\28\29\29\28\131\255\251\29\28"
- 
- tcTable :: [(Int, Int, Int)]
- tcTable =
diff --git a/pkgs/development/compilers/microhs/stage1.nix b/pkgs/development/compilers/microhs/stage1.nix
index 625f1e05ac44..b7d3fd53b7ad 100644
--- a/pkgs/development/compilers/microhs/stage1.nix
+++ b/pkgs/development/compilers/microhs/stage1.nix
@@ -13,23 +13,18 @@ stdenv.mkDerivation (
   args'
   // {
     pname = "microhs-stage1";
-    patches =
-      (args'.patches or [ ])
-      ++ lib.optionals microhs-boot.usesHugs [
-        patches/simple-unicode.patch
-      ];
 
     makeFlags = [ "PREFIX=${placeholder "out"}" ];
     installTargets = [
-      "targets.conf"
       "oldinstall"
     ];
 
     buildPhase = ''
       runHook preBuild
       mkdir -p bin
+      make $makeFlags mhs.conf
       printf 'Building bin/mhs using ${microhs-boot}/bin/mhs\n'
-      ${microhs-boot}/bin/mhs -l -imhs -isrc -ipaths MicroHs.Main -o bin/mhs
+      MHSDIR=. ${lib.getExe microhs-boot} -l -imhs -isrc -ipaths MicroHs.Main -o bin/mhs
       runHook postBuild
     '';
   }
diff --git a/pkgs/development/compilers/microhs/stage2.nix b/pkgs/development/compilers/microhs/stage2.nix
index fa8b9d3640f3..d931f5a54cfb 100644
--- a/pkgs/development/compilers/microhs/stage2.nix
+++ b/pkgs/development/compilers/microhs/stage2.nix
@@ -24,9 +24,10 @@ stdenv.mkDerivation (
 
     env = {
       CABALDIR = "${placeholder "out"}/lib/mcabal";
+      MHSDIR = "${microhs-stage1}/lib/mhs";
     };
 
-    dontBuild = true;
+    buildFlags = [ "mhs.conf" ];
 
     installPhase = ''
       runHook preInstall
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 1a0c3c508c13..984f88c5df2e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -69,8 +69,8 @@ let
     ghc912 = sets.ghc9125;
     ghc914 = sets.ghc9141;
 
-    microhs_0_15 = sets.microhs_0_15_4_0;
-    microhs = sets.microhs_0_15;
+    microhs_0_16 = sets.microhs_0_16_8_0;
+    microhs = sets.microhs_0_16;
   };
 in
 {
@@ -237,10 +237,10 @@ in
         );
 
       microhs-boot = callPackage ../development/compilers/microhs/boot.nix {
-        microhs-src = bb.compiler.microhs_0_15_4_0;
+        microhs-src = bb.compiler.microhs_0_16_8_0;
       };
 
-      microhs_0_15_4_0 = callPackage ../development/compilers/microhs/0.15.4.0.nix {
+      microhs_0_16_8_0 = callPackage ../development/compilers/microhs/0.16.8.0.nix {
         inherit (bb.compiler) microhs-boot;
       };
     }
@@ -347,9 +347,9 @@ in
           }
         );
 
-      microhs_0_15_4_0 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.microhs_0_15_4_0;
-        ghc = bh.compiler.microhs_0_15_4_0;
+      microhs_0_16_8_0 = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.microhs_0_16_8_0;
+        ghc = bh.compiler.microhs_0_16_8_0;
         compilerConfig = callPackage ../development/haskell-modules/configuration-microhs.nix { };
         packageSetConfig = bootstrapPackageSet;
       };

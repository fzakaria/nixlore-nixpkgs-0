From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy: fix for justStaticExecutables
Date: Fri, 21 Nov 2025 01:55:30 +0000
Message-ID: <463608.c3560979968@nixpkgs.nixlore.dev>
In-Reply-To: <463608@nixpkgs.nixlore.dev>
References: <463608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463608#issuecomment-3560979968
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested basic functionality with:

Calc.y
```hs
{
module Main where
import Data.Char (isDigit, isSpace)
}

%name calc
%tokentype { Token }
%error { parseError }
%token
    int     { TokenInt $$ }
    '+'     { TokenPlus }

%%

Exp : Exp '+' int    { $1 + $3 }
    | int            { $1 }

{
data Token
      = TokenInt Int
      | TokenPlus
      deriving Show

lexer :: String -> [Token]
lexer [] = []
lexer (c:cs)
    | isSpace c = lexer cs
    | isDigit c = lexerNum (c:cs)
    | c == '+'  = TokenPlus : lexer cs
    | otherwise = error $ "Unknown character: " ++ [c]

lexerNum :: String -> [Token]
lexerNum cs = TokenInt (read num) : lexer rest
  where (num,rest) = span isDigit cs

parseError :: [Token] -> a
parseError _ = error "Parse error"

main :: IO ()
main = do
    let input = "10 + 20 + 30"
    print $ "Input: " ++ input
    print $ "Result: " ++ show (calc (lexer input))
}
```
```console
$ ./result/bin/happy Calc.y
Warning: With happy 2.0, the --ghc flag has become non-optional. To suppress this warning, pass the --ghc flag.

$ nix run nixpkgs#ghc -- Calc.hs -o calc
[1 of 2] Compiling Main             ( Calc.hs, Calc.o )
[2 of 2] Linking calc

$ ./calc
"Input: 10 + 20 + 30"
"Result: 60"
```

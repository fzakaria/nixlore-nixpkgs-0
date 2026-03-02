From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Mon, 02 Mar 2026 18:32:36 +0000
Message-ID: <495873.rc2874025932@nixpkgs.nixlore.dev>
In-Reply-To: <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev> <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#discussion_r2874025932
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -187,6 +235,12 @@ rec {
>      `set`
>  
>      : 1\. Function argument
> +
> +    # Type
> +
> +    ```
> +    lowPrioSet :: (Map string Derivation) -> (Map string Derivation)

I am not a big fan of borrowing more from haskell.

In haskell:
1. `string` should be `String`: Type names in Haskell must start with an uppercase letter. Lowercase string would be interpreted as a type variable.                                     
 2. Parentheses are unnecessary: While not wrong, the parens around Map String Derivation are redundant here.

Idiomatic Haskell:                                                                                      
                                                                                                                        
 ```haskell                                                                                                             
   lowPrioSet :: Map String Derivation -> Map String Derivation                                                         
 ```                                                                                                                    
                                                                                                                        
If string is intentionally a type variable (i.e., polymorphic over the key type), then it would be valid but you'd     
 typically use a or k by convention:
                                              
 ```haskell                                                                                                             
   lowPrioSet :: Map k Derivation -> Map k Derivation                                                                   
 ```      

I would look into some other files in lib first to see if there is convention in place that we can borrow instead.

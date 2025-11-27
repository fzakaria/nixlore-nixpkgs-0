From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution: Backup failed because of tar dependancy
Date: Thu, 27 Nov 2025 01:09:13 +0000
Message-ID: <465392.c3583776966@nixpkgs.nixlore.dev>
In-Reply-To: <465392@nixpkgs.nixlore.dev>
References: <465392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465392#issuecomment-3583776966
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is your root cause taken from a checkout of the evolution source code (tar is not on the path, for which `propagatedBuildInputs = [ tar other_packages are here];` is the solution. Also note that this same source file also contains references to other packages, which likely also aren't specified. ):
> 
> ```
> static gboolean
> check_prog_exists (const gchar *prog)
> {
> 	gchar *path;
> 
> 	path = g_find_program_in_path (prog);
> 
> 	if (!path) {
> 		g_warning ("Program '%s' does not exist", prog);
> 
> 		result = RESULT_FAILED;
> 
> 		if (g_strcmp0 (prog, "tar") == 0)
> 			result = RESULT_TAR_NOT_FOUND;
> 		else if (g_strcmp0 (prog, "gzip") == 0)
> 			result = RESULT_GZIP_NOT_FOUND;
> 		else if (g_strcmp0 (prog, "xz") == 0)
> 			result = RESULT_XZ_NOT_FOUND;
> 		else
> 			g_warning ("%s: Called with unhandled program '%s'", G_STRFUNC, prog);
> 
> 		return FALSE;
> 	}
> 
> 	g_free (path);
> 
> 	return TRUE;
> }
> ```

The solution is incorrect as those are attrs for use in the build, thanks for the source code snippet though.

The real solution is to substituteInPlace those, or wrap the executable. ~~In this case substituteInPlace is better~~ there are many uses of those so a wrapper is better

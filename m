From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tabcmd: 2.0.18 -> 2.0.20
Date: Wed, 22 Apr 2026 20:17:41 +0000
Message-ID: <512325.r4157678768@nixpkgs.nixlore.dev>
In-Reply-To: <512325@nixpkgs.nixlore.dev>
References: <512325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512325#pullrequestreview-4157678768
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks CLI translations. Looking at the [upstream diff](https://github.com/tableau/tabcmd/compare/v2.0.18...v2.0.19), it looks like they changed a bunch of translation-related code.

`$out/bin/tabcmd --help`
<pre>
usage: tabcmd [-h] [-s <URL>] [-t SITEID] [--token-name <TOKEN NAME> | -u <USER>] [--token-value <TOKEN VALUE> | -p <PASSWORD> |
              --password-file <FILE> | --token-file <FILE>] [--no-prompt] [-c  | --no-certcheck] [--no-cookie] [-x <HOST:PORT> | --no-proxy]
              [--timeout <SECONDS>] [--continue-if-exists] [--country {de,en,es,fr,it,ja,ko,pt,sv,zh}]
              [--language {de,en,es,fr,it,ja,ko,pt,sv,zh}] [-l {TRACE,DEBUG,INFO,ERROR}] [-v] [--query-page-size <PAGE_SIZE>]
              {<command> [command args]} ...

tabcmd <command> -- tabcmd.howto

tabcmdparser.global.connections:
  -h, --help            show this help message and exit
  -s, --server <URL>    Use the specified Tableau Server URL. If no protocol is specified, http:// is assumed
  -t, --site SITEID     Use the specified Tableau Server site. Specify an empty string () to force use of the default site
  --token-name <TOKEN NAME>
                        tabcmd.options.token_name
  -u, --username <USER>
                        Use the specified Tableau Server user name
  --token-value <TOKEN VALUE>
                        tabcmd.options.token_value
  -p, --password <PASSWORD>
                        Use the specified Tableau Server password
  --password-file <FILE>
                        Read the Tableau Server password from FILE
  --token-file <FILE>   tabcmd.options.token_file
  --no-prompt           Do not prompt for a password
  -c, --use-certificate
                        Use client certificate to sign in
  --no-certcheck        Do not validate the SSL certificate
  --no-cookie           Do not save the session ID when signing in. Subsequent commands will need to sign in again. If unspecified, default is to
                        save the session ID
  -x, --proxy <HOST:PORT>
                        Use the specified HTTP proxy
  --no-proxy            Do not use a HTTP proxy
  --timeout <SECONDS>   How long to wait, in seconds, for the server to complete processing the command. The default is to wait until the server
                        responds

tabcmdparser.global.behaviors:
  --continue-if-exists  tabcmd.options.conflicts
  --country {de,en,es,fr,it,ja,ko,pt,sv,zh}
                        If not using user's default locale, the country abbreviation for locale (find in IANA Language Subtag Registry). Must use
                        with --language
  --language {de,en,es,fr,it,ja,ko,pt,sv,zh}
                        tabcmd.options.language.detailed
  -l, --logging-level {TRACE,DEBUG,INFO,ERROR}
                        tabcmd.options.log
  -v, --version         version.description
  --query-page-size <PAGE_SIZE>
                        Specify the page size for query results.

tabcmdparser.help.commands:
  tabcmdparser.help.specific

  {<command> [command args]}
    addusers            Add users to a group
    createextracts      Create extracts for a published workbook or data source
    creategroup         Create a local group
    createproject       Create a project
    createsite          Create a site
    createsiteusers     Create users on the current site
    decryptextracts     Decrypt extracts on a site
    delete              Delete a workbook or data source from the server
    deleteextracts      Delete extracts for a published workbook or data source
    deletegroup         Delete a group
    deleteproject       Delete a project
    deletesite          Delete a site
    deletesiteusers     Delete site users
    editsite            Edit a site
    encryptextracts     Encrypt extracts on a site
    export              Export the data or image of a view from the server
    get                 Get a file from the server
    listsites           List sites for user
    list                tabcmd.listing.short_description
    login               Sign in to the server
    logout              Sign out from the server
    publish             Publish a workbook, data source, or extract to the server
    publishsamples      Publishes sample workbooks to the specified project. Existing samples will be overwritten.
    reencryptextracts   Reencrypt extracts on a site
    refreshextracts     Refresh the extracts of a workbook or data source on the server
    removeusers         Remove users from a group
    help                tabcmdparser.help.description

tabcmdparser.help.link
</pre>
